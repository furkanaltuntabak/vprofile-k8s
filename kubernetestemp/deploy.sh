#!/bin/bash

echo "🚀 VProfile Kubernetes Deployment Starting..."

# Check if kubectl is available
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl not found. Please install kubectl first."
    exit 1
fi

# Check cluster connection
echo "🔍 Checking cluster connection..."
if ! kubectl cluster-info &> /dev/null; then
    echo "❌ Cannot connect to Kubernetes cluster. Please check your kubeconfig."
    exit 1
fi

echo "✅ Cluster connection successful"

# Deploy in correct order
echo "📦 Deploying Secret..."
kubectl apply -f secret.yaml

echo "💾 Deploying PVC..."
kubectl apply -f dbpvc.yaml

echo "🗄️ Deploying Database..."
kubectl apply -f dbdeploy.yaml
kubectl apply -f dbservice.yaml

echo "⚡ Deploying Cache (Memcached)..."
kubectl apply -f mcdep.yaml
kubectl apply -f mcservice.yaml

echo "📨 Deploying Queue (RabbitMQ)..."
kubectl apply -f rmqdeploy.yaml
kubectl apply -f rmqservice.yaml

echo "🖥️ Deploying Application (Tomcat)..."
kubectl apply -f appdeploy.yaml
kubectl apply -f appservice.yaml

echo "🌐 Deploying Ingress..."
kubectl apply -f appingress.yaml

echo "⏳ Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/vprodb-deployment
kubectl wait --for=condition=available --timeout=300s deployment/vprocache-deployment
kubectl wait --for=condition=available --timeout=300s deployment/vpromq-deployment
kubectl wait --for=condition=available --timeout=300s deployment/vproapp-deployment

echo "📊 Checking deployment status..."
kubectl get pods -l app=vprodb
kubectl get pods -l app=vprocache
kubectl get pods -l app=vpromq
kubectl get pods -l app=vproapp

echo "🔗 Services:"
kubectl get svc

echo "🌍 Ingress:"
kubectl get ingress

echo "✅ VProfile deployment completed successfully!"
echo "🌐 Access your application at: http://kube.furkan41.xyz"
echo "📝 Configure DNS: kube.furkan41.xyz → a533d3b8b4fd747a4af5a19156375353-613149226.us-west-1.elb.amazonaws.com"