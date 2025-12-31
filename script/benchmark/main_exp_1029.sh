    ./change_data.sh wiki20m_1mbkt_worker_data_hnsw_naive_16_hnsw && \
    ./distributed_run_session.sh -n wiki100m_shard_dstb -r naive_param_tester -w 12 -p 50200 -s && date && \
    ./change_data.sh wiki20m_1mbkt_worker_data_hnsw_similarity_16_hnsw && \
    sleep 60 && ./distributed_run_session.sh -n wiki20m_sim_dstb -r bare_hnsw -w 12 -p 50200 -s && date && \
    sleep 60 && ./distributed_run_session.sh -n wiki20m_hf_impr_dstb -r test_hf_impr -w 12 -p 50200 -s && date && \
    ./change_data.sh wiki20m_1mbkt_worker_data_hnsw_similarity_16_hnsw_graph_partition && \
    sleep 60 && ./distributed_run_session.sh -n wiki20m_graph_hf_impr_dstb -r test_hf_impr -w 12 -p 50200 -s && date && \
    ./change_data.sh wiki20m_worker_data_hnsw_pyramid_16_hnsw && \
    sleep 60 && ./distributed_run_session.sh -n wiki20m_pyramid_dstb -r pyramid_tester -w 12 -p 50200 -s && date

