export PYTHONPATH=/mnt/HDD4/phudh/robotic/openvla-oft/LIBERO:$PYTHONPATH

python experiments/robot/libero/run_libero_eval.py \
  --pretrained_checkpoint moojink/openvla-7b-oft-finetuned-libero-spatial \
  --task_suite_name libero_spatial