# ReleaseGuard 🛡️

A Docker-based application deployment project with automated CI/CD, container security scanning, and deployment rollback.

## 🚀 Project Overview

ReleaseGuard automates the process of building, scanning, and publishing Docker images using GitHub Actions.

## 🛠️ Tech Stack

- Docker
- Docker Hub
- GitHub Actions
- Trivy Security Scanner
- Nginx
- Bash Scripting

## ⚙️ CI/CD Pipeline

1. Checkout source code.
2. Build Docker image.
3. Scan image vulnerabilities using Trivy.
4. Test deployment and rollback script.
5. Login to Docker Hub.
6. Push Docker image with multiple tags.

## 🔐 Security

Trivy scans Docker images for HIGH and CRITICAL vulnerabilities. The pipeline blocks publishing if such vulnerabilities are detected.

## 🐳 Run Locally

```bash
docker build -t releaseguard:v1 .
docker run -d -p 8081:80 --name releaseguard-app releaseguard:v1
```

Open: http://127.0.0.1:8081

## 🔄 Deployment and Rollback

The `deploy.sh` script deploys a new container, checks application health, and restores the previous container if deployment fails.

Run:

```bash
./deploy.sh releaseguard:v1
```

## 📦 Docker Hub

Docker images are published automatically through GitHub Actions.

## 👨‍💻 Author

DevOps Learning Project — ReleaseGuard