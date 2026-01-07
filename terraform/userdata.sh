#!/bin/bash
set -eux

apt update
apt install -y docker.io nvidia-container-toolkit

systemctl enable docker
systemctl start docker

nvidia-ctk runtime configure --runtime=docker
systemctl restart docker

docker run -d --restart unless-stopped \
  --gpus all \
  -p 8000:8000 \
  vllm/vllm-openai \
  --model deepseek-ai/deepseek-coder-6.7b-instruct \
  --dtype auto
