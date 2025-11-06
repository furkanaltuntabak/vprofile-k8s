# VProfile Kubernetes Application

Multi-tier web application deployed on Kubernetes with microservices architecture.

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Nginx Ingress │    │   Tomcat App    │    │     MySQL DB    │
│   (External)    │───▶│   (Frontend)    │───▶│   (Database)    │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                                │                        │
                                ▼                        │
                       ┌─────────────────┐               │
                       │   Memcached     │               │
                       │   (Cache)       │               │
                       └─────────────────┘               │
                                │                        │
                                ▼                        │
                       ┌─────────────────┐               │
                       │   RabbitMQ      │               │
                       │   (Message Q)   │               │
                       └─────────────────┘               │
                                                         │
                       ┌─────────────────┐               │
                       │ Persistent Vol  │◀──────────────┘
                       │   (Storage)     │
                       └─────────────────┘
```

## 📦 Components

| Service | Image | Port | Replicas | Purpose |
|---------|-------|------|----------|---------|
| **VProfile App** | `rasimfurkan/myapp` | 8080 | 2 | Main web application |
| **MySQL Database** | `rasimfurkan/mydb` | 3306 | 1 | Data persistence |
| **Memcached** | `memcached:latest` | 11211 | 1 | Caching layer |
| **RabbitMQ** | `rabbitmq:latest` | 5672 | 1 | Message queue |

## 🚀 Quick Start

### Prerequisites
- Kubernetes cluster (v1.20+)
- kubectl configured
- NGINX Ingress Controller

### Deploy
```bash
cd kubernetestemp
chmod +x deploy.sh
./deploy.sh
```

### Access
- **URL**: http://kube.furkan41.xyz
- **DNS**: Configure `kube.furkan41.xyz` → Load Balancer IP

## 📁 File Structure

```
kubernetestemp/
├── deploy.sh           # Automated deployment script
├── secret.yaml         # Credentials (base64 encoded)
├── dbpvc.yaml          # MySQL persistent volume claim
├── dbdeploy.yaml       # MySQL deployment
├── dbservice.yaml      # MySQL service
├── mcdep.yaml          # Memcached deployment
├── mcservice.yaml      # Memcached service
├── rmqdeploy.yaml      # RabbitMQ deployment
├── rmqservice.yaml     # RabbitMQ service
├── appdeploy.yaml      # Application deployment
├── appservice.yaml     # Application service
└── appingress.yaml     # Ingress configuration
```

## ⚙️ Configuration

### Environment Variables
```yaml
DB_HOST: vprodb
DB_PORT: 3306
DB_NAME: accounts
MEMCACHED_HOST: vprocache01
MEMCACHED_PORT: 11211
RABBITMQ_HOST: vpromq01
RABBITMQ_PORT: 5672
```

### Secrets
```bash
# Default credentials (change in production)
DB_PASSWORD: vprodbpass
RABBITMQ_USER: guest
RABBITMQ_PASS: guest
```

## 🔧 Manual Commands

### Deploy Individual Components
```bash
# Secrets and Storage
kubectl apply -f secret.yaml
kubectl apply -f dbpvc.yaml

# Database
kubectl apply -f dbdeploy.yaml
kubectl apply -f dbservice.yaml

# Cache
kubectl apply -f mcdep.yaml
kubectl apply -f mcservice.yaml

# Message Queue
kubectl apply -f rmqdeploy.yaml
kubectl apply -f rmqservice.yaml

# Application
kubectl apply -f appdeploy.yaml
kubectl apply -f appservice.yaml
kubectl apply -f appingress.yaml
```

### Monitor Deployment
```bash
# Check pods
kubectl get pods

# Check services
kubectl get svc

# Check ingress
kubectl get ingress

# View logs
kubectl logs -l app=vproapp
```

### Scale Application
```bash
kubectl scale deployment vproapp-deployment --replicas=3
```

## 🛠️ Troubleshooting

### Common Issues
```bash
# Pod not starting
kubectl describe pod <pod-name>

# Service connectivity
kubectl exec -it <pod-name> -- nslookup <service-name>

# Database connection
kubectl exec -it <app-pod> -- nc -zv vprodb 3306

# Check persistent volume
kubectl get pv,pvc
```

### Health Checks
```bash
# Application health
curl http://kube.furkan41.xyz/health

# Database status
kubectl exec -it <db-pod> -- mysql -u root -p -e "SHOW DATABASES;"
```

## 🔒 Security Notes

- Change default passwords in production
- Use proper RBAC policies
- Enable network policies
- Regular security updates

## 📊 Monitoring

### Resource Usage
```bash
kubectl top pods
kubectl top nodes
```

### Logs
```bash
kubectl logs -f deployment/vproapp-deployment
kubectl logs -f deployment/vprodb-deployment
```

## 🚨 Cleanup

```bash
# Delete all resources
kubectl delete -f .

# Or delete by labels
kubectl delete all -l project=vprofile
```

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Test changes
4. Submit pull request

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

---

**Author**: Furkan  
**Contact**: [GitHub Profile](https://github.com/rasimfurkan)