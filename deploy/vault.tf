variable "vault_architecture" {
  type        = string
  description = "Vault deployment architecture: standalone or ha"
  default     = "ha"
}

variable "vault_replicas" {
  type        = number
  description = "Number of Vault server replicas"
  default     = 3
}

variable "vault_service_type" {
  type        = string
  description = "Kubernetes service type for Vault"
  default     = "ClusterIP"
}

variable "vault_token" {
  type        = string
  description = "Vault root token"
  default     = ""
  sensitive   = true
}

resource "helm_release" "vault" {
  name             = "vault"
  namespace        = var.namespace
  repository       = "https://helm.releases.hashicorp.com"
  chart            = "vault"
  version          = "0.34.1"
  create_namespace = false
  timeout          = 1200

  set = [
    {
      name  = "server.ha.enabled"
      value = var.vault_architecture == "ha" ? "true" : "false"
    },
    {
      name  = "server.ha.replicas"
      value = var.vault_replicas
    },
    {
      name  = "server.ha.raft.enabled"
      value = var.vault_architecture == "ha" ? "true" : "false"
    },
    {
      name  = "server.service.enabled"
      value = "true"
    },
    {
      name  = "server.service.type"
      value = var.vault_service_type
    },
    {
      name  = "ui.enabled"
      value = "true"
    },
    {
      name  = "ui.serviceType"
      value = var.vault_service_type
    }
  ]
}

resource "null_resource" "vault_init" {
  depends_on = [
    helm_release.vault
  ]

  provisioner "local-exec" {
    command = <<-EOT
      kubectl exec -n ${var.namespace} vault-0 -- \
        vault operator init \
        -format=json > vault-init.json
    EOT
  }
}
