#!/bin/bash

cd ..
echo $PWD

# create a new tmux session
tmux new -s deep10m_ablation -d

# change data to deep10m_worker_data_hnsw_similarity_16_hnsw
tmux send-keys -t deep10m_ablation "./change_data.sh deep10m_worker_data_hnsw_similarity_16_hnsw" C-m
tmux send-keys -t deep10m_ablation "date" C-m

# run deep10m ablation experiment
tmux send-keys -t deep10m_ablation "./run_session.sh -c 16 -n deep10m_16w_hf_impr_even   -p 54600 -r   local_test_hf_impr -s -w 16" C-m
tmux send-keys -t deep10m_ablation "date" C-m
tmux send-keys -t deep10m_ablation "./run_session.sh -c 16 -n deep10m_16w_nohf_impr_even -p 54600 -r local_test_impr_nohf -s -w 16" C-m
tmux send-keys -t deep10m_ablation "date" C-m
tmux send-keys -t deep10m_ablation "./run_session.sh -c 16 -n deep10m_16w_hf_noimpr_even -p 54600 -r local_test_hf_noimpr -s -w 16" C-m
tmux send-keys -t deep10m_ablation "date" C-m
tmux send-keys -t deep10m_ablation "./run_session.sh -c 16 -n deep10m_16w_sim -p 54600 -r local_similarity_metak_tester -s -w 16" C-m
