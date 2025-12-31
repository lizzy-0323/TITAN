./change_data.sh deep100m_worker_data_hnsw_hakes_16_bf
./distributed_run_session.sh -n deep100m_hakes_dstb -r ivf -w 16 -p 50200 -s
./change_data.sh sift100m_worker_data_hnsw_hakes_16_bf
./distributed_run_session.sh -n sift100m_hakes_dstb -r ivf -w 16 -p 50200 -s
./change_data.sh space100m_worker_data_hnsw_hakes_16_bf
./distributed_run_session.sh -n space100m_hakes_dstb -r ivf -w 16 -p 50200 -s
