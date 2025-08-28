""
# 🚀 Docker & NVIDIA Container Toolkit Installation Guide

This guide provides a step-by-step approach to installing Docker and the NVIDIA Container Toolkit on a Linux-based system using the `dnf` package manager.

---

## 📝 Prerequisites
Ensure your system is up to date before proceeding.

---

## 📌 **Step 1:** Update the System Packages
To start, update the system packages:

```bash
sudo yum update -y
sudo dnf install -y dnf-utils zip unzip
```

---

## 📌 **Step 2:** Add the Docker Repository
Add the Docker repository to access the latest packages:

```bash
sudo dnf config-manager --add-repo=https://download.docker.com/linux/centos/docker-ce.repo
```

---

## 📌 **Step 3:** Install Docker Packages
Remove any existing `runc` package and install Docker components:

```bash
sudo dnf remove -y runc
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin --nobest
```

---

## 📌 **Step 4:** Start and Enable Docker Service
Enable Docker to start at boot and launch the service:

```bash
sudo systemctl enable docker.service
sudo systemctl start docker.service
```

---

## 📌 **Step 5:** Verify Docker Installation
Check the Docker status and version:

```bash
sudo systemctl status docker.service
sudo docker info
sudo docker version
```

---

## 📌 **Step 6:** Test Docker Installation
Run a test container to confirm Docker is working correctly:

```bash
sudo docker run hello-world
```

---

# 🖥️ **Install NVIDIA Container Toolkit**
Reference: [NVIDIA Installation Guide](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)

---

## 📌 **Step 1:** Clean DNF Cache
```bash
sudo dnf clean expire-cache
```

---

## 📌 **Step 2:** Add NVIDIA Container Toolkit Repository
```bash
curl -s -L https://nvidia.github.io/libnvidia-container/stable/rpm/nvidia-container-toolkit.repo | \
  sudo tee /etc/yum.repos.d/nvidia-container-toolkit.repo
```

---

## 📌 **Step 3:** Install NVIDIA Container Toolkit
```bash
sudo dnf install -y nvidia-container-toolkit
```

---

## 📌 **Step 4:** Configure NVIDIA Runtime
```bash
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker
sudo docker info | grep -i runtime
```

---

## 📌 **Step 5:** Verify Installation
Run the following to confirm everything is correctly configured:

```bash
sudo docker run --rm --gpus all nvidia/cuda:12.4.0-base-ubi8 nvidia-smi
```


Reboot
```bash
sudo reboot
```


---

# 🔗 **References**
1. [Oracle Base: Docker Installation on Oracle Linux OL8](https://oracle-base.com/articles/linux/docker-install-docker-on-oracle-linux-ol8)
2. [Oracle Blog: NVIDIA Docker and GPU Cloud on Oracle Linux 7](https://blogs.oracle.com/cloud-infrastructure/post/nvidia-docker-and-gpu-cloud-on-oracle-linux-7)
3. [OCI NVIDIA Driver Updates](https://docs.oracle.com/en/learn/deploy-nvidia-nim-on-oke/index.html#task-2-update-the-nvidia-drivers-optional)
4. [NVIDIA Installation Guide](http://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)
""