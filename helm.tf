provider "helm" {
  kubernetes = {
    config_path = pathexpand("~/.kube/config")
  }
}

resource "helm_release" "ingress_nginx" {
  name             = "ingress-nginx"
  repository       = "https://kubernetes.github.io/ingress-nginx"
  chart            = "ingress-nginx"
  namespace        = "ingress-nginx"
  create_namespace = true
  version          = "4.13.3" # Use the latest stable version
  values = [
    file("helm-values/ingress-nginx-values.yaml")
  ]
  depends_on = [null_resource.run_config_envs]
}

locals {
  helm_kubeconfig = yamldecode(talos_cluster_kubeconfig.this.kubeconfig_raw)
}
