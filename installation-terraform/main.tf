terraform {
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }

    kubernetes = {
        source = "hashicorp/kubernetes"
        version = "~> 3.5"
    }
  }
}

provider "helm" {
  kubernetes = {
    config_path = "~/.kube/config"
  }
}

provider "kubernetes" {
    config_path = "~/.kube/config"
}

resource "helm_release" "base" {
  name             = "istio-base"
  repository       = "https://blob.istio.io/istio-release/charts"
  chart            = "base"
  namespace        = "istio-system"
  create_namespace = true
  take_ownership = true

  version = "1.32.0"

  wait    = true
  timeout = 300
}

resource "helm_release" "istiod" {
  name             = "istiod"
  repository       = "https://blob.istio.io/istio-release/charts"
  chart            = "istiod"
  namespace        = "istio-system"
  create_namespace = true
  take_ownership = true

  version = "1.32.0"


  wait    = true
  timeout = 300
}

resource "helm_release" "istio-ingressgateway" {
  name             = "istio-ingressgateway"
  repository       = "https://blob.istio.io/istio-release/charts"
  chart            = "gateway"
  namespace        = "istio-system"
  create_namespace = true
  take_ownership = true

  version = "1.32.0"
  set = [
    {
        name = "service.type"
        value = "NodePort"
    }
  ]


  wait    = true
  timeout = 300
}


