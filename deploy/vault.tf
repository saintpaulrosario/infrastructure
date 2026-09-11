# variable "vault_architecture" {
#   type        = string
#   description = "Vault deployment architecture: standalone or ha"
#   default     = "standalone"
# }
#
# variable "vault_replicas" {
#   type        = number
#   description = "Number of Vault server replicas"
#   default     = 1
# }
#
# variable "vault_service_type" {
#   type        = string
#   description = "Kubernetes service type for Vault server"
#   default     = "ClusterIP"
# }
#
# resource "helm_release" "vault" {
#   name             = "vaul-main"
#   namespace        = var.namespace
#   repository       = "https://helm.releases.hashicorp.com"
#   chart            = "vault"
#   version          = "0.34.1"
#   create_namespace = false
#   timeout          = 1200
#
#   set = [
#     {
#       name  = "server.ha.enabled"
#       value = "false"
#     },
#     {
#       name  = "server.service.enabled"
#       value = "true"
#     },
#     {
#       name  = "server.service.type"
#       value = "ClusterIP"
#     },
#     {
#       name  = "ui.enabled"
#       value = "true"
#     },
#     {
#       name  = "ui.serviceType"
#       value = "LoadBalancer"
#     }
#   ]
# }