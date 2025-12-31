./change_data.sh sift100m_4mbkt_worker_data_hnsw_similarity_16_hnsw
./distributed_run_session.sh -n sift100m_sim_dstb -r bare_hnsw -w 16 -p 50200 -s
date
./distributed_run_session.sh -n sift100m_hf_impr_dstb -r test_hf_impr -w 16 -p 50200 -s
date
./change_data.sh deep100m_worker_data_hnsw_pyramid_16_hnsw 
./distributed_run_session.sh -n deep100m_pyramid_dstb -r pyramid_tester -w 16 -p 50200 -s 
date
./change_data.sh sift100m_worker_data_hnsw_pyramid_16_hnsw 
./distributed_run_session.sh -n sift100m_pyramid_dstb -r pyramid_tester -w 16 -p 50200 -s 
date
./change_data.sh space100m_worker_data_hnsw_pyramid_16_hnsw 
./distributed_run_session.sh -n space100m_pyramid_dstb -r pyramid_tester -w 16 -p 50200 -s 
date
./change_data.sh wiki20m_worker_data_hnsw_pyramid_16_hnsw 
./distributed_run_session.sh -n wiki20m_pyramid_dstb -r pyramid_tester -w 16 -p 50200 -s 
date

