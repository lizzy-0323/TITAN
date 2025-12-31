./change_data.sh deep10m_worker_data_hnsw_naive_16_hnsw
./distributed_run_session.sh -n deep10m_naive_16w_dstb -r naive_param_tester -w 16 -p 50200 -s
date
./change_data.sh deep10m_worker_data_hnsw_naive_12_hnsw
./distributed_run_session.sh -n deep10m_naive_12w_dstb -r naive_param_tester -w 12 -p 50200 -s
date
./change_data.sh deep10m_worker_data_hnsw_naive_8_hnsw
./distributed_run_session.sh -n deep10m_naive_8w_dstb -r naive_param_tester -w 8 -p 50200 -s
date
./change_data.sh deep10m_worker_data_hnsw_naive_4_hnsw
./distributed_run_session.sh -n deep10m_naive_4w_dstb -r naive_param_tester -w 4 -p 50200 -s
date


./change_data.sh deep10m_worker_data_hnsw_similarity_16_hnsw
./distributed_run_session.sh -n deep10m_similarity_16w_dstb -r test_hf_impr  -w 16 -p 50200 -s
date
./change_data.sh deep10m_worker_data_hnsw_similarity_12_hnsw
./distributed_run_session.sh -n deep10m_similarity_12w_dstb -r test_hf_impr -w 12 -p 50200 -s
date
./change_data.sh deep10m_worker_data_hnsw_similarity_8_hnsw
./distributed_run_session.sh -n deep10m_similarity_8w_dstb -r test_hf_impr -w 8 -p 50200 -s
date
./change_data.sh deep10m_worker_data_hnsw_similarity_4_hnsw
./distributed_run_session.sh -n deep10m_similarity_4w_dstb -r test_hf_impr -w 4 -p 50200 -s
date



