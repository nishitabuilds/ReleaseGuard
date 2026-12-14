# ReleaseGuard 🛡️

A DevOps project demonstrating automated application delivery, Docker containerization, security scanning, CI/CD automation, Kubernetes orchestration, and monitoring with alert notifications.

## 🚀 Project Overview

ReleaseGuard automates the application build and deployment workflow using GitHub Actions and Docker. It also demonstrates container security scanning, AWS EC2 deployment, Kubernetes orchestration, and monitoring with Prometheus and Grafana.

## 🛠️ Tech Stack

- **CI/CD:** GitHub Actions
- **Containerization:** Docker, Docker Hub
- **Security:** Trivy
- **Web Server:** Nginx
- **Cloud:** AWS EC2
- **Orchestration:** Kubernetes, Helm
- **Monitoring:** Prometheus, Grafana
- **Alerting:** Discord Webhooks

## ⚙️ CI/CD Pipeline

The GitHub Actions workflow automates these steps:

1. Checks out the source code.
2. Builds the Docker image.
3. Scans the image for security vulnerabilities using Trivy.
4. Authenticates with Docker Hub.
5. Publishes Docker images with version tags.
6. Deploys the application to AWS EC2.

## 🔐 Container Security

Trivy is integrated into the CI/CD pipeline to scan Docker images for HIGH and CRITICAL vulnerabilities.

The pipeline is configured to fail when vulnerabilities matching the configured severity criteria are detected.

## 🐳 Run Locally with Docker

Clone the repository:

```bash
git clone https://github.com/nishitabuilds/ReleaseGuard.git
cd ReleaseGuard
```

Build the Docker image:

```bash
docker build -t releaseguard:v1 .
```

Run the container:

```bash
docker run -d -p 8081:80 --name releaseguard-app releaseguard:v1
```

Open the application:

http://127.0.0.1:8081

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

Prometheus and Grafana are deployed using Helm to monitor the local Kubernetes cluster.

- Prometheus collects Kubernetes metrics.
- Grafana visualizes cluster and pod metrics.
- A custom `ReleaseGuard-Pod-Down` alert rule detects pods that are not Ready.
- Discord receives alert notifications through a webhook.

A simulated pod failure scenario was tested to verify the alerting and Discord notification workflow.

**Monitoring scope:** This setup currently monitors the local Kubernetes cluster, not the AWS EC2 instance.

## 🔄 Deployment and Rollback

The project includes a deployment and rollback script demonstrating deployment health checks and recovery.

## 📦 Docker Hub

Docker images are published through the GitHub Actions workflow.

## 👨‍💻 Author

**ReleaseGuard — DevOps Portfolio Project**

GitHub: https://github.com/nishitabuilds/ReleaseGuard
