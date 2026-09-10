data "kubernetes_secret" "ghcr_secret" {
  metadata {
    name      = "ghcr-secret"
    namespace = var.namespace
  }
}

data "kubernetes_namespace" "namespace" {
  metadata {
    name = "alpha"
  }
}

data "local_file" "vault_init" {
  filename = "${path.module}/vault-init.json"

  depends_on = [
    null_resource.vault_init
  ]
}


