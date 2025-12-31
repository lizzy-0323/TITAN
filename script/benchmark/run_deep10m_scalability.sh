#!/bin/bash
cd ..
echo $PWD

defaultPort=50200

if [ -n "$1" ]; then
    port=$1
else
    port=$defaultPort
fi

# create a new tmux session
tmux new -s deep10m_scalability -d

# run deep10m scalability experiment
tmux send-keys -t deep10m_scalability "./change_data.sh deep10m_worker_data_hnsw_similarity_12_hnsw" C-m
tmux send-keys -t deep10m_scalability "./run_session.sh -c 12 -n deep10m_12w_hf_impr -r local_test_hf_impr -s -w 12 -p $port" C-m
tmux send-keys -t deep10m_scalability "./change_data.sh deep10m_worker_data_hnsw_similarity_8_hnsw" C-m
tmux send-keys -t deep10m_scalability "./run_session.sh -c 8 -n deep10m_8w_hf_impr -r local_test_hf_impr -s -w 8 -p $port" C-m
tmux send-keys -t deep10m_scalability "./change_data.sh deep10m_worker_data_hnsw_similarity_4_hnsw" C-m
tmux send-keys -t deep10m_scalability "./run_session.sh -c 4 -n deep10m_4w_hf_impr -r local_test_hf_impr -s -w 4 -p $port" C-m
tmux send-keys -t deep10m_scalability "./change_data.sh deep10m_worker_data_hnsw_similarity_16_hnsw" C-m
tmux send-keys -t deep10m_scalability "./run_session.sh -c 16 -n deep10m_16w_hf_impr -r local_test_hf_impr -s -w 16 -p $port" C-m

tmux send-keys -t deep10m_scalability "./change_data.sh deep10m_worker_data_hnsw_naive_4_hnsw" C-m
tmux send-keys -t deep10m_scalability "./run_session.sh -c 4 -n deep10m_4w_shard -r local_naive_param_tester -s -w 4 -p $port" C-m
tmux send-keys -t deep10m_scalability "./change_data.sh deep10m_worker_data_hnsw_naive_12_hnsw" C-m
tmux send-keys -t deep10m_scalability "./run_session.sh -c 12 -n deep10m_12w_shard -r local_naive_param_tester -s -w 12 -p $port" C-m
tmux send-keys -t deep10m_scalability "./change_data.sh deep10m_worker_data_hnsw_naive_8_hnsw" C-m
tmux send-keys -t deep10m_scalability "./run_session.sh -c 8 -n deep10m_8w_shard -r local_naive_param_tester -s -w 8 -p $port" C-m
tmux send-keys -t deep10m_scalability "./change_data.sh deep10m_worker_data_hnsw_naive_16_hnsw" C-m
tmux send-keys -t deep10m_scalability "./run_session.sh -c 16 -n deep10m_16w_shard -r local_naive_param_tester -s -w 16 -p $port" C-m
