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
tmux new -s multi_shard -d

# tmux send-keys -t multi_shard "./change_data.sh deep100m_10mbkt_worker_data_hnsw_similarity_16_hnsw" C-m
# tmux send-keys -t multi_shard "./run_session.sh -c 16 -n deep100m_single_shard_dstb -r local_test_hf_impr -w 16 -p 50200 -s" C-m
# tmux send-keys -t multi_shard "date" C-m
# tmux send-keys -t multi_shard "./change_data.sh deep100m_10mbkt_worker_data_hnsw_similarity_16_hnsw_graph_partition" C-m
# tmux send-keys -t multi_shard "./run_session.sh -c 16 -n deep100m_multi_shard_graph_dstb -r local_test_hf_impr -w 16 -p 50200 -s" C-m
# tmux send-keys -t multi_shard "date" C-m
# tmux send-keys -t multi_shard "./change_data.sh deep100m_10mbkt_worker_data_hnsw_similarity_16_hnsw_overlap_2" C-m
# tmux send-keys -t multi_shard "./run_session.sh -c 16 -n deep100m_multi_shard_overlap_2_dstb -r local_test_hf_impr -w 16 -p 50200 -s" C-m
# tmux send-keys -t multi_shard "date" C-m


tmux send-keys -t multi_shard "./change_data.sh wiki20m_0.2mbkt_worker_data_hnsw_similarity_16_hnsw" C-m
tmux send-keys -t multi_shard "./run_session.sh -c 16 -n wiki20m_0.2mbkt_single_shard_dstb -r local_test_hf_impr -w 16 -p 50200 -s" C-m
tmux send-keys -t multi_shard "date" C-m
tmux send-keys -t multi_shard "./change_data.sh wiki20m_0.2mbkt_worker_data_hnsw_similarity_16_hnsw_graph_partition" C-m
tmux send-keys -t multi_shard "./run_session.sh -c 16 -n wiki20m_0.2mbkt_multi_shard_graph_dstb -r local_test_hf_impr -w 16 -p 50200 -s" C-m
tmux send-keys -t multi_shard "date" C-m
tmux send-keys -t multi_shard "./change_data.sh wiki20m_0.2mbkt_worker_data_hnsw_similarity_16_hnsw_overlap_2" C-m
tmux send-keys -t multi_shard "./run_session.sh -c 16 -n wiki20m_0.2mbkt_multi_shard_overlap_2_dstb -r local_test_hf_impr -w 16 -p 50200 -s" C-m
tmux send-keys -t multi_shard "date" C-m
