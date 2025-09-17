set -e

NAME="kubernetes-demo-api"
USERNAME="samimraj1845"
IMAGE="$USERNAME/$NAME:latest"




echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE

echo "Applying Kubernetes configurations..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting the status of pods and services..."
kubectl get pods

echo "Getting the status of services..."
kubectl get services

echo "Fetching the main service"
kubectl get service $NAME-service