./change_data.sh wiki20m_1mbkt_worker_data_hnsw_naive_16_hnsw 
./distributed_run_session.sh -n wiki20m_shard_dstb -r naive_param_tester -w 16 -p 50200 -s 
date 
./change_data.sh wiki20m_1mbkt_worker_data_hnsw_similarity_16_hnsw 
./distributed_run_session.sh -n wiki20m_sim_dstb -r bare_hnsw -w 16 -p 50200 -s 
date 
./distributed_run_session.sh -n wiki20m_hf_impr_dstb -r test_hf_impr -w 16 -p 50200 -s 
date 
./change_data.sh wiki20m_1mbkt_worker_data_hnsw_similarity_16_hnsw_graph_partition 
./distributed_run_session.sh -n wiki20m_graph_hf_impr_dstb -r test_hf_impr -w 16 -p 50200 -s 
date 
./change_data.sh wiki20m_worker_data_hnsw_hakes_16_bf 
./distributed_run_session.sh -n wiki20m_hakes_dstb -r ivf -w 16 -p 50200 -s 
date 
./change_data.sh wiki20m_worker_data_hnsw_pyramid_16_hnsw 
./distributed_run_session.sh -n wiki20m_pyramid_dstb -r pyramid_tester -w 16 -p 50200 -s 
date
