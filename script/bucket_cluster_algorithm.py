import hnswlib
import numpy as np
from scipy.spatial.distance import cdist
from sklearn.cluster import KMeans


def kmeans(
    bucket_centroids: np.ndarray, num_nodes: int, num_overlap: int
) -> np.ndarray:
    num_buckets = bucket_centroids.shape[0]
    bucket_node_assignments = np.zeros((num_buckets, num_overlap), dtype=np.int32)
    bucket_kmeans = KMeans(n_clusters=num_nodes)
    node_centroids = bucket_kmeans.fit(bucket_centroids).cluster_centers_

    for i in range(num_buckets):
        distances = np.linalg.norm(bucket_centroids[i] - node_centroids, axis=1)
        closest_nodes = np.argsort(distances)[:num_overlap]
        bucket_node_assignments[i] = closest_nodes
    return bucket_node_assignments


def adaptive_kmeans(
    bucket_centroids: np.ndarray, num_nodes: int, num_max_assignments: int = 2
) -> np.ndarray:
    num_buckets = bucket_centroids.shape[0]
    bucket_kmeans = KMeans(n_clusters=num_nodes)
    node_centroids = bucket_kmeans.fit(bucket_centroids).cluster_centers_

    centroid_stats = compute_centroid_stats(bucket_centroids, node_centroids)

    bucket_node_assignments = np.full(
        (num_buckets, num_max_assignments), -1, dtype=np.int32
    )

    for i in range(num_buckets):
        assignments = assign_point(
            bucket_centroids[i],
            node_centroids,
            centroid_stats,
        )
        if len(assignments) == 0:
            distances = cdist([bucket_centroids[i]], node_centroids)[0]
            assignments = [np.argmin(distances)]

        bucket_node_assignments[i, : len(assignments)] = assignments

    return bucket_node_assignments


def get_graph_neighbors(index: hnswlib.Index, k=10):
    ids = index.get_ids_list()
    vectors = index.get_items(ids)
    neighbors, _ = index.knn_query(vectors, k, num_threads=16)
    return neighbors


def graph_partition(
    bucket_centroids: np.ndarray,
    num_nodes: int,
    threshold: float = 0.6,
    num_max_assignments: int = 2,
) -> np.ndarray:
    num_buckets = bucket_centroids.shape[0]
    bucket_node_assignments = np.full(
        (num_buckets, num_max_assignments), -1, dtype=np.int32
    )
    bucket_kmeans = KMeans(n_clusters=num_nodes)
    bucket_node_labels = bucket_kmeans.fit_predict(bucket_centroids)
    meta_hnsw = hnswlib.Index(space="l2", dim=bucket_centroids.shape[1])
    meta_hnsw.init_index(
        max_elements=bucket_centroids.shape[0], ef_construction=200, M=16
    )
    meta_hnsw.add_items(bucket_centroids, num_threads=16)
    neighbors = get_graph_neighbors(meta_hnsw, k=10)

    for i in range(num_buckets):
        bucket_neighbors = neighbors[i]

        neighbor_nodes = [bucket_node_labels[neighbor] for neighbor in bucket_neighbors]

        node_counts = {}
        for node in neighbor_nodes:
            if node in node_counts:
                node_counts[node] += 1
            else:
                node_counts[node] = 1

        sorted_nodes = sorted(node_counts.items(), key=lambda x: x[1], reverse=True)

        original_node = bucket_node_labels[i]
        bucket_node_assignments[i, 0] = original_node

        total_neighbors = len(bucket_neighbors)
        assigned_count = 1

        for node, count in sorted_nodes:
            if node == original_node:
                continue

            node_ratio = count / total_neighbors

            if node_ratio >= threshold and assigned_count < num_max_assignments:
                bucket_node_assignments[i, assigned_count] = node
                assigned_count += 1

            if assigned_count >= num_max_assignments:
                break


    return bucket_node_assignments


def assign_point(
    point: np.ndarray,
    centroids: np.ndarray,
    centroid_stats: dict,
    omega: float = 1.2,
    gamma: float = 1.1,
    capacity_threshold: float = 0.1,
    num_max_assignments: int = 2,
) -> list:
    distances = cdist([point], centroids)[0]
    sorted_indices = np.argsort(distances)

    assigned_indices = []

    for idx in sorted_indices:
        if len(assigned_indices) >= num_max_assignments:
            break

        dist = distances[idx]
        density = centroid_stats["densities"][idx]

        is_high_risk = density > capacity_threshold

        avg_dist_c = centroid_stats["avg_distances"][idx]
        min_dist_c = centroid_stats["min_distances"][idx]

        if is_high_risk:
            if dist < gamma * min_dist_c:
                assigned_indices.append(idx)
                centroid_stats["points_per_centroid"][idx] += 1
                centroid_stats["avg_distances"][idx] = (
                    centroid_stats["avg_distances"][idx]
                    * (centroid_stats["points_per_centroid"][idx] - 1)
                    + dist
                ) / centroid_stats["points_per_centroid"][idx]
                centroid_stats["min_distances"][idx] = min(
                    dist, centroid_stats["min_distances"][idx]
                )
        else:
            if len(assigned_indices) == 0 or dist < omega * avg_dist_c:
                assigned_indices.append(idx)
                centroid_stats["points_per_centroid"][idx] += 1
                centroid_stats["avg_distances"][idx] = (
                    centroid_stats["avg_distances"][idx]
                    * (centroid_stats["points_per_centroid"][idx] - 1)
                    + dist
                ) / centroid_stats["points_per_centroid"][idx]
                centroid_stats["min_distances"][idx] = min(
                    dist, centroid_stats["min_distances"][idx]
                )
    return assigned_indices


def compute_centroid_stats(points: np.ndarray, centroids: np.ndarray) -> dict:
    num_points = len(points)
    num_centroids = len(centroids)

    distances = cdist(points, centroids)

    stats = {
        "min_distances": np.min(distances, axis=0),
        "avg_distances": np.mean(distances, axis=0),
        "assignments": np.argmin(distances, axis=1),
        "densities": np.zeros(num_centroids),
        "points_per_centroid": np.zeros(
            num_centroids, dtype=np.int32
        ),
    }

    unique, counts = np.unique(stats["assignments"], return_counts=True)
    stats["densities"][unique] = counts / num_points

    return stats
