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


resource "null_resource" "vault_init" {
  depends_on = [
    helm_release.vault
  ]

  provisioner "local-exec" {
    command = <<-EOT
      kubectl exec -n ${var.namespace} vault-0 -- \
        vault operator init -format=json > vault-init.json
    EOT
  }
}

data "local_file" "vault_init" {
  depends_on = [
    null_resource.vault_init
  ]

  filename = "${path.module}/vault-init.json"
}

locals {
  vault_init = jsondecode(data.local_file.vault_init.content)
}
