# Crave — Food Ordering Micro-Project

A single-page, responsive food ordering demo built with HTML, CSS, and JavaScript. It is served by Nginx in Docker and deployed locally to Kubernetes using Minikube.

## Features
- Responsive restaurant landing page
- Food categories and sample menu
- Interactive cart and quantity controls
- Subtotal, delivery fee, and total calculation
- Demo checkout and order confirmation
- Kubernetes Deployment with two replicas, Service, and health probes

> This is a front-end demonstration only. It does not send real orders, save customer details, use a database, or collect payments.

## Project files
- `index.html`: website
- `Dockerfile`: image build instructions
- `k8s.yaml`: Kubernetes Deployment and NodePort Service

## Quick start on Windows PowerShell
Run these commands in the folder containing the files.

### 1. Build the image
```powershell
docker build -t crave-food-ordering:v1 .
```

### 2. Run with Docker
```powershell
docker run --name crave-demo -p 8080:80 -d crave-food-ordering:v1
```
Open http://localhost:8080

Inspect:
```powershell
docker ps
docker logs crave-demo
docker stop crave-demo
docker rm crave-demo
```

### 3. Start Kubernetes with Minikube
Make sure Docker Desktop is running:
```powershell
minikube start --driver=docker
minikube status
kubectl get nodes
```

### 4. Make the image available to Minikube
```powershell
minikube image load crave-food-ordering:v1
```

### 5. Deploy
```powershell
kubectl apply -f k8s.yaml
kubectl get deployments
kubectl get pods -o wide
kubectl get services
```

### 6. Open the website
```powershell
minikube service crave-service
```
Minikube opens the service URL in a browser. If it prints a URL instead, copy it into your browser. Keep the terminal open if the command says the tunnel/process must remain running.

Alternative:
```powershell
kubectl port-forward service/crave-service 8081:80
```
Then open http://localhost:8081 and keep that terminal open.

### 7. Demonstrate management
```powershell
kubectl scale deployment crave-web --replicas=3
kubectl get pods
kubectl rollout status deployment/crave-web
kubectl describe deployment crave-web
kubectl logs deployment/crave-web
kubectl delete pod <one-pod-name>
kubectl get pods -w
```
Replace `<one-pod-name>` with an actual pod name from `kubectl get pods`. Kubernetes should create a replacement pod because the Deployment maintains the desired replica count.

Scale back:
```powershell
kubectl scale deployment crave-web --replicas=2
```

### 8. Cleanup
```powershell
kubectl delete -f k8s.yaml
minikube stop
```
Optional, if you want to remove the local cluster:
```powershell
minikube delete
```

## Troubleshooting
- `docker` command not found: install/start Docker Desktop and reopen PowerShell.
- Docker daemon unavailable: open Docker Desktop and wait until it says it is running.
- `ImagePullBackOff`: check the image name and run `minikube image load crave-food-ordering:v1`.
- Pods pending or cluster not starting: check available memory, virtualization, and `minikube status`.
- Port 8080 already used: choose another host port, e.g. `-p 8082:80`.
- For Kubernetes local image use, keep `imagePullPolicy: IfNotPresent` and load the image into Minikube.

## Architecture
Browser → NodePort Service → Kubernetes Deployment → 2 Nginx Pods → static `index.html`
