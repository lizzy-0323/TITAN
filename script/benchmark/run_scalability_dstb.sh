./change_data.sh sift10m_worker_data_hnsw_similarity_16_hnsw
./distributed_run_session.sh -n sift10m_16w_hf_impr_dstb -r test_hf_impr -w 16 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_similarity_12_hnsw
./distributed_run_session.sh -n sift10m_12w_hf_impr_dstb -r test_hf_impr -w 12 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_similarity_8_hnsw
./distributed_run_session.sh -n sift10m_8w_hf_impr_dstb -r test_hf_impr -w 8 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_similarity_4_hnsw
./distributed_run_session.sh -n sift10m_4w_hf_impr_dstb -r test_hf_impr -w 4 -p 50200 -s

./change_data.sh sift10m_worker_data_hnsw_naive_16_hnsw
./distributed_run_session.sh -n sift10m_16w_shard_dstb -r naive_param_tester -w 16 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_naive_12_hnsw
./distributed_run_session.sh -n sift10m_12w_shard_dstb -r naive_param_tester -w 12 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_naive_8_hnsw
./distributed_run_session.sh -n sift10m_8w_shard_dstb -r naive_param_tester -w 8 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_naive_4_hnsw
./distributed_run_session.sh -n sift10m_4w_shard_dstb -r naive_param_tester -w 4 -p 50200 -s

./change_data.sh sift10m_worker_data_hnsw_similarity_16_hnsw
./distributed_run_session.sh -n sift10m_16w_hf_impr_dstb -r test_hf_impr -w 16 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_similarity_12_hnsw
./distributed_run_session.sh -n sift10m_12w_hf_impr_dstb -r test_hf_impr -w 12 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_similarity_8_hnsw
./distributed_run_session.sh -n sift10m_8w_hf_impr_dstb -r test_hf_impr -w 8 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_similarity_4_hnsw
./distributed_run_session.sh -n sift10m_4w_hf_impr_dstb -r test_hf_impr -w 4 -p 50200 -s

./change_data.sh sift10m_worker_data_hnsw_naive_16_hnsw
./distributed_run_session.sh -n sift10m_16w_shard_dstb -r naive_param_tester -w 16 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_naive_12_hnsw
./distributed_run_session.sh -n sift10m_12w_shard_dstb -r naive_param_tester -w 12 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_naive_8_hnsw
./distributed_run_session.sh -n sift10m_8w_shard_dstb -r naive_param_tester -w 8 -p 50200 -s
./change_data.sh sift10m_worker_data_hnsw_naive_4_hnsw
./distributed_run_session.sh -n sift10m_4w_shard_dstb -r naive_param_tester -w 4 -p 50200 -s


# ./change_data.sh sift10m_worker_data_hnsw_similarity_16_hnsw && 
#  ./distributed_run_session.sh -n sift10m_16w_hf_impr_dstb -r test_hf_impr -w 16 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_similarity_12_hnsw && 
#  ./distributed_run_session.sh -n sift10m_12w_hf_impr_dstb -r test_hf_impr -w 12 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_similarity_8_hnsw && 
#  ./distributed_run_session.sh -n sift10m_8w_hf_impr_dstb -r test_hf_impr -w 8 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_similarity_4_hnsw && 
#  ./distributed_run_session.sh -n sift10m_4w_hf_impr_dstb -r test_hf_impr -w 4 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_naive_16_hnsw && 
#  ./distributed_run_session.sh -n sift10m_16w_shard_dstb -r naive_param_tester -w 16 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_naive_12_hnsw && 
#  ./distributed_run_session.sh -n sift10m_12w_shard_dstb -r naive_param_tester -w 12 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_naive_8_hnsw && 
#  ./distributed_run_session.sh -n sift10m_8w_shard_dstb -r naive_param_tester -w 8 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_naive_4_hnsw && 
#  ./distributed_run_session.sh -n sift10m_4w_shard_dstb -r naive_param_tester -w 4 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_similarity_16_hnsw && 
#  ./distributed_run_session.sh -n sift10m_16w_hf_impr_dstb -r test_hf_impr -w 16 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_similarity_12_hnsw && 
#  ./distributed_run_session.sh -n sift10m_12w_hf_impr_dstb -r test_hf_impr -w 12 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_similarity_8_hnsw && 
#  ./distributed_run_session.sh -n sift10m_8w_hf_impr_dstb -r test_hf_impr -w 8 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_similarity_4_hnsw && 
#  ./distributed_run_session.sh -n sift10m_4w_hf_impr_dstb -r test_hf_impr -w 4 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_naive_16_hnsw && 
#  ./distributed_run_session.sh -n sift10m_16w_shard_dstb -r naive_param_tester -w 16 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_naive_12_hnsw && 
#  ./distributed_run_session.sh -n sift10m_12w_shard_dstb -r naive_param_tester -w 12 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_naive_8_hnsw && 
#  ./distributed_run_session.sh -n sift10m_8w_shard_dstb -r naive_param_tester -w 8 -p 50200 -s && date && 
#  ./change_data.sh sift10m_worker_data_hnsw_naive_4_hnsw && 
#  ./distributed_run_session.sh -n sift10m_4w_shard_dstb -r naive_param_tester -w 4 -p 50200 -s && date
