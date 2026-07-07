CUDA_VISIBLE_DEVICES=1 torchrun --standalone --nnodes 1 --nproc-per-node 1 vla-scripts/finetune.py \
  --data_root_dir /mnt/HDD4/phudh/robotic/openvla-oft/create_dataset/collected_data/rlds_format/piper \
  --dataset_name grasp_and_place_eef  \
  --run_root_dir /mnt/HDD4/phudh/robotic/openvla-oft/result/train_grasp_and_place_EEF \
  --use_l1_regression True \
  --use_diffusion False \
  --use_film False \
  --num_images_in_input 2 \
  --use_proprio True \
  --batch_size 8 \
  --learning_rate 5e-4 \
  --num_steps_before_decay 100000 \
  --max_steps 40000 \
  --save_freq 5000 \
  --save_latest_checkpoint_only False \
  --image_aug True \
  --lora_rank 32 \
  --wandb_entity "dohuuphu25-ee11-national-yang-ming-chiao-tung-university" \
  --wandb_project "openvla-oft-grasp-place_EEF" \
  --run_id_note parallel_dec--8_acts_chunk--continuous_acts--L1_regression--3rd_person_img--wrist_img--proprio_state_EEF  \
  # --resume True \
  # --resume_step 5000 \
  # --vla_path "/mnt/HDD4/phudh/robotic/openvla-oft/result/train_grasp_and_place/openvla-7b+grasp_and_place+b8+lr-0.0005+lora-r32+dropout-0.0--image_aug--parallel_dec--8_acts_chunk--continuous_acts--L1_regression--3rd_person_img--wrist_img--proprio_state--5000_chkpt"


# raw - tested
  # torchrun --standalone --nnodes 1 --nproc-per-node 1 vla-scripts/finetune.py \
  # --vla_path openvla/openvla-7b \
  # --data_root_dir /mnt/HDD4/phudh/robotic/openvla-oft/dataset/modified_libero_rlds \
  # --dataset_name libero_spatial_no_noops \
  # --run_root_dir /mnt/HDD4/phudh/robotic/openvla-oft/result/train_raw \
  # --use_l1_regression True \
  # --use_diffusion False \
  # --use_film False \
  # --num_images_in_input 2 \
  # --use_proprio True \
  # --batch_size 8 \
  # --learning_rate 5e-4 \
  # --num_steps_before_decay 100000 \
  # --max_steps 150005 \
  # --save_freq 10000 \
  # --save_latest_checkpoint_only False \
  # --image_aug True \
  # --lora_rank 32 \
  # --wandb_entity "YOUR_WANDB_ENTITY" \
  # --wandb_project "YOUR_WANDB_PROJECT" \
  # --run_id_note parallel_dec--8_acts_chunk--continuous_acts--L1_regression--3rd_person_img--wrist_img--proprio_state