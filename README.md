# DiffuCoder-7B-Instruct — Build & Run (Docker + GPU + Jupyter) on OCI

This guide shows how to **build** a Docker image and **run** a GPU-accelerated Jupyter environment for the model `apple/DiffuCoder-7B-Instruct` on **Oracle Cloud Infrastructure (OCI)**.

> **Base image**: `pytorch/pytorch:2.4.0-cuda12.4-cudnn9-devel`  
> **Package manager**: `pip`  
> **Frameworks**: PyTorch + Hugging Face Transformers  
> **Target**: Inference in a Jupyter Notebook

---

## 1) Prerequisites on the OCI VM

1. A GPU-enabled OCI instance (e.g., **A100 40GB** or similar).  
2. **NVIDIA driver** installed on the host (check with `nvidia-smi`).  
3. **NVIDIA Container Toolkit** installed so Docker can pass the GPU through:  
   - On most modern Docker installs (19.03+), you run with `--gpus all`.  
4. **Docker** installed and running.  
5. (Optional) Open port **8888** in your **Security List / NSG** to access Jupyter from your browser, or use an SSH tunnel.

Quick checks:
```bash
# GPU and drivers visible?
nvidia-smi

# Docker version
docker --version
```

---












### 🐍 Install Python 3.9, Pip, Git, and Hugging Face CLI

> Oracle Linux 9 usually comes with Python 3.9+ preinstalled. This section ensures compatibility.

```bash

# Enable EPEL for OL9
sudo dnf install -y oracle-epel-release-el9
sudo dnf config-manager --set-enabled ol9_developer_EPEL

# Install Python 3.9 and pip
sudo dnf install -y python3.9 python3.9-pip

# Check versions
python3.9 --version
pip3.9 --version

# Set python3/pip to point to version 3.9
sudo ln -sf /usr/bin/python3.9 /usr/bin/python
sudo ln -sf /usr/bin/pip3.9 /usr/bin/pip

# Upgrade pip and install Hugging Face CLI
pip install --upgrade pip
pip install "huggingface_hub[cli]"

# Install Git
sudo yum install -y git
```

### 🔥 Allow FastAPI Port Through Firewall

```bash
sudo firewall-cmd --zone=public --add-port=8000/tcp --permanent
sudo firewall-cmd --reload
```

Also, make sure the **ingress rule** for port `8000` is open in the **VCN/subnet**.

---

## 📦 3. Download Wan2.1 Models and Code


```bash
mkdir -p model_repo
cd model_repo
```

### Download the models and repo:

Download only the VACE version

```bash
huggingface-cli download apple/DiffuCoder-7B-Instruct --local-dir ./DiffuCoder-7B-Instruct --local-dir-use-symlinks False

huggingface-cli download apple/DiffuCoder-7B-Base --local-dir ./DiffuCoder-7B-Base --local-dir-use-symlinks False

```













___

## 2) Example `Dockerfile`

> check the file `Dockerfile` 
---

## 3) Build the image

From the folder where your `Dockerfile` lives:
```bash
docker build -t diffucoder:latest .
```

This will:
- Pull the base image (`pytorch/pytorch:2.4.0-cuda12.4-cudnn9-devel`)
- Install Python packages (Transformers, Jupyter, etc.)

> **Tip:** The first build can take several minutes. Subsequent builds reuse layers.

---

## 4) Run the container (GPU + Jupyter)

```bash
docker run --gpus all -it --rm \
  -p 8888:8888 \
  -v $(pwd)/model_repo:/app/model_repo \
  -v $(pwd)/experiments:/app/experiments \
  -v $(pwd):/workspace \
  diffucoder:latest
```

- `--gpus all` → enables the GPU inside the container.  
- `-p 8888:8888` → exposes Jupyter on host port 8888.  
- `-v $(pwd):/workspace` → mounts your current folder into the container at `/workspace`.  

When the container starts, JupyterLab logs will print a URL with a token, e.g.:
```
http://127.0.0.1:8888/lab?token=...
```
Open it in your browser (replace `127.0.0.1` with your OCI VM public IP if you are not tunneling).

> **Security**: On OCI, ensure Security List / NSG allows inbound TCP 8888, **or** use an SSH tunnel:
> ```bash
> ssh -i <key.pem> -L 8888:localhost:8888 opc@<OCI_PUBLIC_IP>
> ```

---

## 5) Verify GPU inside the container

In a new Jupyter notebook cell (or container shell):
```bash
!nvidia-smi
```

You should see your NVIDIA GPU (e.g., A100) and memory stats. If not, check your host drivers and Docker GPU runtime.

---

## 6) Inference notebook

Check these notebooks:
1. [experiment_DiffuCoder-7B-Instruct.ipynb](experiments/experiment_DiffuCoder-7B-Instruct.ipynb)
2. [experiment_DiffuCoder-7B-Base.ipynb](experiments/experiment_DiffuCoder-7B-Base.ipynb)


## 6) References:

1. https://github.com/apple/ml-diffucoder/tree/main
2. https://huggingface.co/apple/DiffuCoder-7B-Instruct