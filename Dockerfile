FROM runpod/worker-comfyui:5.10.0-base

RUN mkdir -p /comfyui/models/checkpoints /comfyui/models/vae && \
    wget -O /comfyui/models/checkpoints/waiIllustriousSDXL_v170.safetensors \
      https://huggingface.co/LyliaEngine/waiIllustriousSDXL_v170/resolve/main/waiIllustriousSDXL_v170.safetensors && \
    wget -O /comfyui/models/vae/sdxl_vae.safetensors \
      https://huggingface.co/stabilityai/sdxl-vae/resolve/main/sdxl_vae.safetensors && \
    ls -lh /comfyui/models/checkpoints/ /comfyui/models/vae/
