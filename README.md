# Docker and Kubernetes Application Deployment

## Project Overview

This project demonstrates the containerization and deployment of a web application using Docker and Kubernetes.

The application is packaged into a Docker image, published to Docker Hub, and deployed on a local Kubernetes cluster using Minikube.

The project focuses on practical DevOps skills, including containerization, orchestration, application health checks, resource management, rolling updates, and version control using Git and GitHub.

## Technologies Used

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Development environment |
| Docker | Application containerization |
| Docker Hub | Docker image registry |
| Kubernetes | Container orchestration |
| Minikube | Local Kubernetes cluster |
| kubectl | Kubernetes cluster management |
| Nginx | Web server |
| Git | Version control |
| GitHub | Source code management |

## Project Architecture

```text
        Application Code
               |
               v
           Dockerfile
               |
               v
          Docker Image
               |
               v
           Docker Hub
               |
               v
       Kubernetes Deployment
               |
               v
          3 Kubernetes Pods
               |
               v
       Kubernetes Service
               |
               v
        Web Application
```

## Project Features

- Created a custom Docker image using Nginx.
- Used a non-root user for improved container security.
- Built and published Docker image versions v1, v2, and v3.
- Deployed the application using Kubernetes Deployment.
- Configured three application replicas.
- Implemented Kubernetes readiness and liveness probes.
- Configured CPU and memory requests and limits.
- Implemented rolling updates.
- Configured Kubernetes NodePort Service.
- Verified application availability using HTTP requests.
- Configured Docker health checks.
- Managed project source code using Git and GitHub.
- Added `.gitignore` rules to help protect sensitive files.

## Docker Image

Docker Hub Repository:

https://hub.docker.com/r/challanavaneeth/devops-web-app

Latest project image:

```text
challanavaneeth/devops-web-app:v3
```

Pull the image:

```bash
docker pull challanavaneeth/devops-web-app:v3
```

## Kubernetes Deployment

The application is deployed using the following Kubernetes resources:

**Deployment**
- Name: `devops-web-deployment`
- Replicas: 3
- Container Port: 8080
- Image: `challanavaneeth/devops-web-app:v3`

**Service**
- Name: `devops-web-service`
- Type: NodePort
- Service Port: 80
- Target Port: 8080
- NodePort: 30080

## Deployment Steps

### 1. Clone the repository

```bash
git clone https://github.com/challanavaneeth-DevOps/docker-kubernetes-project.git
```

### 2. Navigate to the project directory

```bash
cd docker-kubernetes-project
```

### 3. Build the Docker image

```bash
docker build -t my-devops-app:v3 .
```

### 4. Run the Docker container

```bash
docker run -d --name devops-web -p 8080:8080 my-devops-app:v3
```

### 5. Check the running container

```bash
docker ps
```

### 6. Start Minikube

```bash
minikube start --driver=docker
```

### 7. Apply Kubernetes Deployment

```bash
kubectl apply -f deployment.yaml
```

### 8. Apply Kubernetes Service

```bash
kubectl apply -f service.yaml
```

### 9. Check Kubernetes Pods

```bash
kubectl get pods -o wide
```

### 10. Check Deployment

```bash
kubectl get deployment
```

### 11. Check Service

```bash
kubectl get svc
```

### 12. Verify application access

```bash
minikube ip
```

Use the returned Minikube IP with NodePort 30080:

```text
http://MINIKUBE-IP:30080
```

## Useful Kubernetes Commands

Check all Pods:

```bash
kubectl get pods
```

Check Deployment:

```bash
kubectl describe deployment devops-web-deployment
```

Check Service:

```bash
kubectl describe service devops-web-service
```

Check application logs:

```bash
kubectl logs deployment/devops-web-deployment
```

Check rollout status:

```bash
kubectl rollout status deployment/devops-web-deployment
```

Check rollout history:

```bash
kubectl rollout history deployment/devops-web-deployment
```

## Git Commands Used

Check repository status:

```bash
git status
```

Stage project files:

```bash
git add .
```

Commit changes:

```bash
git commit -m "Update project documentation"
```

Push changes to GitHub:

```bash
git push origin main
```

## Learning Outcomes

Through this project, I gained practical experience in:

- Docker image creation and management.
- Container deployment and troubleshooting.
- Kubernetes Deployments and Services.
- Pod management and self-healing.
- Application health monitoring.
- Resource requests and limits.
- Rolling updates and deployment verification.
- Git and GitHub workflow.
- Basic container security practices.

## Author

**Navaneeth Kumar**

GitHub: https://github.com/challanavaneeth-DevOps

Docker Hub: https://hub.docker.com/u/challanavaneeth

---

**Project:** Docker and Kubernetes Application Deployment  
**Environment:** Ubuntu Linux + Minikube  
**Status:** Successfully deployed and tested

<!-- Testing GitHub Actions paths-ignore configuration -->

<!-- Mixed file trigger test: documentation -->
