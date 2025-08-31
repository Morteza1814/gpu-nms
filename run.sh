#!/bin/bash
#SBATCH --job-name=gpu-nms
#SBATCH --partition=gpu
#SBATCH --gpus=1
#SBATCH --constraint="a40"
#SBATCH --time=00:10:00
#SBATCH --mem=4G
#SBATCH --output=gpu-nms.out
#SBATCH --error=gpu-nms.out

nvidia-smi

./nmstest detections.txt output.txt
python3 drawrectangles output.txt
