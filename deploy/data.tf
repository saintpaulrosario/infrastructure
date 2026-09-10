data "kubernetes_secret" "ghcr_secret" {
  metadata {
    name      = "ghcr-secret"
    namespace = var.namespace
  }
}

data "kubernetes_namespace" "namespace" {
  metadata {
    name = "main"
  }
}


