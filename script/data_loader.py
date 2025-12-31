from typing import Literal
import numpy as np

data_name_aliases = {
    "sift1m": "sift",
    "sift10k": "siftsmall",
}

data_paths_dict = {
    "sift": {
        "base": "../data/sift/sift_base.fvecs",
        "query": "../data/sift/sift_query.fvecs",
        "groundtruth": "../data/sift/sift_groundtruth.ivecs",
    },
    "siftsmall": {
        "base": "../data/siftsmall/siftsmall_base.fvecs",
        "query": "../data/siftsmall/siftsmall_query.fvecs",
        "groundtruth": "../data/siftsmall/siftsmall_groundtruth.ivecs",
    },
    "deep1m": {
        "base": "../data/deep/deep1M_base.fvecs",
        "query": "../data/deep/deep1B_queries.fvecs",
        "groundtruth": "../data/deep/deep1M_groundtruth.ivecs",
    },
    "deep10m": {
        "base": "../data/deep/deep10M_base.fvecs",
        "query": "../data/deep/deep1B_queries.fvecs",
        "groundtruth": "../data/deep/deep10M_groundtruth.ivecs",
    },
    "deep100m": {
        "base": "../data/deep/deep100M_base.fvecs",
        "query": "../data/deep/deep1B_queries.fvecs",
        "groundtruth": "../data/deep/deep100M_groundtruth.ivecs",
    },
    "gist1m": {
        "base": "../data/gist/gist_base.fvecs",
        "query": "../data/gist/gist_query.fvecs",
        "groundtruth": "../data/gist/gist_groundtruth.ivecs",
    },
    "sift10m": {
        "base": "../data/sift10m/sift10m_base.fvecs",
        "query": "../data/sift10m/sift10m_queries.fvecs",
        "groundtruth": "../data/sift10m/sift100m_groundtruth.ivecs",
    },
    "sift100m": {
        "base": "../data/sift100m/sift100m_base.fvecs",
        "query": "../data/sift100m/sift100m_queries.fvecs",
        "groundtruth": "../data/sift100m/sift100m_groundtruth.ivecs",
    },
    "space100m": {
        "base": "../data/ann-spacev-100m/space100m_base.fvecs",
        "query": "../data/ann-spacev-100m/space100m_queries.fvecs",
        "groundtruth": "../data/ann-spacev-100m/space100m_groundtruth.ivecs",
    },
    "wiki100m": {
        "base": "../data/ann-wiki-100m/wiki100m_base.fvecs",
        "query": "../data/ann-wiki-100m/wiki100m_queries.fvecs",
        "groundtruth": "../data/ann-wiki-100m/wiki100m_groundtruth.ivecs",
    },
    "wiki50m": {
        "base": "../data/ann-wiki-50m/wiki50m_base.fvecs",
        "query": "../data/ann-wiki-50m/wiki50m_queries.fvecs",
        "groundtruth": "../data/ann-wiki-50m/wiki50m_groundtruth.ivecs",
    },
    "wiki20m": {
        "base": "../data/ann-wiki-20m/wiki20m_base.fvecs",
        "query": "../data/ann-wiki-20m/wiki20m_queries.fvecs",
        "groundtruth": "../data/ann-wiki-20m/wiki20m_groundtruth.ivecs",
    },
}


def get_data_paths(dataset: str) -> dict:
    if dataset in data_name_aliases:
        dataset = data_name_aliases[dataset]
    if dataset not in data_paths_dict:
        raise ValueError(f"Invalid dataset: {dataset}")
    return data_paths_dict[dataset]


def get_dataset(
    dataset: Literal["sift", "siftsmall", "deep1m", "deep10m", "sift1m", "deep100m", "gist1m", "sift100m", "space100m", "wiki100m", "wiki50m", "wiki20m"],
) -> tuple:
    data: str = dataset
    if dataset in data_name_aliases:
        data = data_name_aliases[dataset]
    if data not in data_paths_dict:
        raise ValueError(f"Invalid dataset: {dataset}")
    data_paths = data_paths_dict[data]

    return (
        load_data(data_paths["base"]),
        load_data(data_paths["query"]),
        load_data(data_paths["groundtruth"], "ivecs"),
    )


def load_data(file_name: str, file_type: str = "fvecs") -> np.ndarray:
    if file_type == "fvecs":
        return read_fvecs(file_name)
    if file_type == "ivecs":
        return read_ivecs(file_name)
    raise ValueError("Invalid file type")


def read_ivecs(fname):
    a = np.fromfile(fname, dtype="int32")
    d = a[0]
    return a.reshape(-1, d + 1)[:, 1:].copy()


def read_fvecs(fname):
    return read_ivecs(fname).view("float32")


def read_bvecs(fname):
    a = np.fromfile(fname, dtype="uint8")
    d = a.view("int32")[0]
    return a.reshape(-1, d + 4)[:, 4:].copy()


def read_fbin(fname):
    shape = np.fromfile(fname, dtype=np.uint32, count=2)
    if float(shape[0]) * shape[1] * 4 > 2_000_000_000:
        data = np.memmap(fname, dtype=np.float32, offset=8, mode="r").reshape(shape)
    else:
        data = np.fromfile(fname, dtype=np.float32, offset=8).reshape(shape)
    return data
