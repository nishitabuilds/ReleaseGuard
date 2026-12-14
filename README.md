# ReleaseGuard 🛡️

A DevOps project demonstrating automated Docker builds, container security scanning, CI/CD deployment, Kubernetes orchestration, monitoring, and alert notifications.

## 🚀 Project Overview

ReleaseGuard automates the application delivery process using GitHub Actions and Docker. It also demonstrates Kubernetes deployment and monitoring with Prometheus and Grafana.

## 🛠️ Tech Stack

- Docker
- Docker Hub
- GitHub Actions
- Trivy Security Scanner
- Nginx
- AWS EC2
- Kubernetes
- Helm
- Prometheus
- Grafana
- Discord Webhooks

## ⚙️ CI/CD Pipeline

1. Checkout source code.
2. Build the Docker image.
3. Scan image vulnerabilities using Trivy.
4. Authenticate with Docker Hub.
5. Push Docker images with version tags.
6. Deploy the application to AWS EC2.

## 🔐 Container Security

Trivy scans Docker images for HIGH and CRITICAL vulnerabilities. The pipeline is configured to block publishing when vulnerabilities matching the configured severity criteria are detected.

## 🐳 Run Locally with Docker

```bash
docker build -t releaseguard:v1 .
docker run -d -p 8081:80 --name releaseguard-app releaseguard:v1
```

Open: http://127.0.0.1:8081

## ☸️ Kubernetes Deployment

ReleaseGuard is deployed on a local Kubernetes cluster.

Features demonstrated:

- Deployment with 3 replicas
- NodePort service
- ConfigMap and Secret
- Persistent Volume and Persistent Volume Claim
- Readiness and liveness probes
- CPU and memory resource requests and limits
- Rolling update strategy

## 📊 Monitoring and Alerting

Prometheus and Grafana are deployed using Helm.

- Prometheus collects Kubernetes metrics.
- Grafana visualizes cluster and pod metrics.
- A custom `ReleaseGuard-Pod-Down` alert rule detects pods that are not Ready.
- Discord receives alert notifications through a webhook.

An actual pod failure scenario was tested to verify the alert and Discord notification flow.

**Note:** This monitoring setup currently monitors the local Kubernetes cluster, not the AWS EC2 instance.

## 🔄 Deployment and Rollback

The project includes a deployment and rollback script to demonstrate health checks and recovery when a deployment fails.

## 📦 Docker Hub

Docker images are published through the GitHub Actions workflow.

## 👨‍💻 Author

DevOps Portfolio Project — ReleaseGuard