import struct
import numpy as np
from node import Node


def save_node_data(node: Node, save_path: str):
    """Save node data to a binary file that can be read by Go.

    File format:
    - Header:
        - Dimensions (uint32): number of dimensions in data
        - Data count (uint32): number of data points
        - Bucket indices count (uint32)
        - Absolute label indices count (uint32)
    - Data arrays:
        - Bucket indices (int32 array)
        - Absolute label indices (int32 array)
        - Data size per bucket (int32 array)
        - Bucket data (float32 array)
    """

    # Prepare header values
    dimensions = node.data.shape[1]
    data_count = len(node.data)
    bucket_indices_count = len(node.bucket_indices)
    absolute_indices_count = len(node.absolute_label_indices)
    data_size_per_bucket_count = len(node.data_size_per_bucket)

    print("Saving node data:")
    print(f"- Dimensions: {dimensions}")
    print(f"- Data count: {data_count}")
    print(
        f"- Array sizes: bucket_indices={bucket_indices_count}, absolute_indices={absolute_indices_count}, data_size_per_bucket={data_size_per_bucket_count}"
    )

    with open(save_path, "wb") as f:
        # Write header using little-endian format
        f.write(
            struct.pack(
                "<IIIII",  # Little-endian, 4 uint32
                dimensions,
                data_count,
                bucket_indices_count,
                absolute_indices_count,
                data_size_per_bucket_count,
            )
        )

        # Convert arrays to correct type and ensure C-contiguous memory layout
        bucket_indices_int32 = node.bucket_indices.astype(
            np.int32, order="C", copy=False
        )
        absolute_label_indices_int32 = node.absolute_label_indices.astype(
            np.int32, order="C", copy=False
        )
        data_size_per_bucket_int32 = node.data_size_per_bucket.astype(
            np.int32, order="C", copy=False
        )

        # Convert bucket data to float32
        bucket_data_float32_flat = np.concatenate(
            [
                node.bucket(i).astype(np.float32, order="C", copy=False)
                for i in range(node.num_buckets)
            ]
        )

        # Write data arrays in little-endian format
        f.write(bucket_indices_int32.tobytes())
        f.write(absolute_label_indices_int32.tobytes())
        f.write(data_size_per_bucket_int32.tobytes())
        f.write(bucket_data_float32_flat.tobytes())

        # Verify file size
        file_size = f.tell()
        expected_size = (
            5 * 4  # Header (5 uint32s)
            + bucket_indices_count * 4  # Bucket indices (int32)
            + absolute_indices_count * 4  # Absolute label indices (int32)
            + data_size_per_bucket_count * 4  # Data size per bucket (int32)
            + bucket_data_float32_flat.size * 4  # Bucket data (float32)
        )

        if file_size != expected_size:
            raise ValueError(
                f"File size mismatch: got {file_size}, expected {expected_size}"
            )

    print(f"Successfully saved node data to {save_path}")


def save_meta_index_data(
    bucket_centroids: np.ndarray,
    bucket_node_labels: np.ndarray,
    nearest_point_labels: np.ndarray,
    bucket_radiuses: np.ndarray,
    save_path: str,
):
    """
    Save meta index data to a binary file that can be read by Go.
    File format:
    - Header:
        - Dimensions (uint32): number of dimensions in data
        - Data count (uint32): number of buckets
    - Data arrays:
        - Bucket node labels (uint32 array)
        - Bucket centroids (float32 array)
    """

    print("Num Buckets:", bucket_centroids.shape[0])
    print("Dim:", bucket_centroids.shape[1])

    with open(save_path, "wb") as f:
        # Write dimensions
        f.write(
            struct.pack(
                "III",
                bucket_centroids.shape[0],  # num_buckets
                bucket_centroids.shape[1],  # dim
                bucket_node_labels.shape[
                    1
                ],  # max num_nodes for adaptive kmeans and fixed num_nodes for kmeans
            )
        )

        # Write bucket node labels as uint32
        f.write(bucket_node_labels.astype(np.uint32).tobytes())

        # Write bucket centroids as float32
        f.write(bucket_centroids.astype(np.float32).tobytes())
        f.write(nearest_point_labels.astype(np.int32).tobytes())
        f.write(bucket_radiuses.astype(np.float32).tobytes())

def write_fvecs(filename: str, data: np.ndarray):
    """
    将numpy数组写入fvecs格式文件
    
    Args:
        filename: 输出文件名
        data: numpy数组，形状为(n_vectors, dimension)
    """
    print(f"正在写入fvecs文件: {filename}")
    print(f"数据形状: {data.shape}")
    
    with open(filename, 'wb') as f:
        for vector in data:
            # 写入维度信息 (4字节)
            dim = len(vector)
            f.write(struct.pack('i', dim))
            # 写入向量数据 (4*dim字节)
            f.write(struct.pack('f' * dim, *vector))
    
    print(f"成功写入 {len(data)} 个向量到 {filename}")

    
def write_ivecs(filename: str, data: np.ndarray):
    """
    将numpy数组写入ivecs格式文件
    
    Args:
        filename: 输出文件名
        data: numpy数组，形状为(n_vectors, dimension)
    """
    print(f"正在写入ivecs文件: {filename}")
    print(f"数据形状: {data.shape}")
    
    with open(filename, 'wb') as f:
        for vector in data:
            # 写入维度信息 (4字节)
            dim = len(vector)
            f.write(struct.pack('i', dim))
            # 写入向量数据 (4*dim字节)
            f.write(struct.pack('i' * dim, *vector))
    
    print(f"成功写入 {len(data)} 个向量到 {filename}")