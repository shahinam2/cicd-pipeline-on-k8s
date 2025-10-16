The Talos cluster is created by:
https://github.com/siderolabs/contrib/tree/main/examples/terraform/aws

To make your Talos based k8s cluster be able to interact with AWS environment, in variables.tf, 
change variable ccm to true to install the cloud controller manager.

if you want metrics server then change the default value of config_patch_files to include the metrics server patch file path.
docs used: https://docs.siderolabs.com/kubernetes-guides/monitoring-and-observability/deploy-metrics-server

When deployment is over, from the same dir where you ran `terraform apply`, get your config files:
```bash
terraform output -raw kubeconfig > ~/.kube/config
terraform output -raw talosconfig > ~/.talos/config

chmod 600 ~/.kube/config ~/.talos/config
export KUBECONFIG=~/.kube/config
export TALOSCONFIG=~/.talos/config
```

Install nginx ingress controller:
as service type: loadbalancer:
```bash
helm upgrade --install ingress-nginx ingress-nginx/ingress-nginx \
  --namespace ingress-nginx --create-namespace \
  --set controller.ingressClassResource.name=nginx \
  --set controller.ingressClass=nginx \
  --set controller.service.type=LoadBalancer \
  --set controller.service.annotations."service\.beta\.kubernetes\.io/aws-load-balancer-scheme"=internet-facing
```
or as nodeport:
```bash
helm upgrade --install ingress-nginx ingress-nginx/ingress-nginx -n ingress-nginx \
  --set controller.service.type=NodePort \   
  --set controller.service.nodePorts.http=30080 \  
  --set controller.service.nodePorts.https=30443 \  
  --set controller.ingressClassResource.name=nginx \
  --set controller.ingressClass=nginx
```

Deploy the deployment and nodePort service:
Deployment:
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  creationTimestamp: null
  labels:
    app: nginx
  name: nginx
  namespace: nginx-test
spec:
  replicas: 1
  selector:
    matchLabels:
      app: nginx
  strategy: {}
  template:
    metadata:
      creationTimestamp: null
      labels:
        app: nginx
    spec:
      containers:
      - image: nginx
        name: nginx
        resources: {}
status: {}
```

Service:
```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-svc
  namespace: nginx-test
spec:
  selector:
    app: nginx
#   type: NodePort
  ports:
    - protocol: TCP
      port: 80
      targetPort: 80
    #   nodePort: 30001
```

# --------------------------------------------------

### Install Jenkins
add the Jenkins repo as follows:
```bash
helm repo add jenkinsci https://charts.jenkins.io
helm repo update
```


