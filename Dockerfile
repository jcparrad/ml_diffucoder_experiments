# Base image: PyTorch 2.4.0 with CUDA 12.4 and cuDNN 9 (devel version)
FROM pytorch/pytorch:2.4.0-cuda12.4-cudnn9-devel

# Set working directory
WORKDIR /app

# Prevent Python from writing .pyc files and enable unbuffered logs
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Upgrade pip
RUN pip install --upgrade pip

# Install dependencies
RUN pip install --no-cache-dir \
    transformers \
    safetensors \
    jupyter \
    jupyterlab \
    accelerate \
    sentencepiece \
    huggingface_hub

# Expose Jupyter Notebook port
EXPOSE 8888

# Default command: launch JupyterLab (or Notebook)
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token=''", "--NotebookApp.password=''"]

