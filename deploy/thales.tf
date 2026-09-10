# variable "application" {
#   description = "Name of application"
#   type        = string
#   default     = "thales"
#   sensitive   = false
# }
#
# variable "image" {
#   description = "Docker image for the application"
#   type        = string
#   default     = "ghcr.io/saintpaulrosario/thales-main:0.0.1-snapshot"
#   sensitive   = false
# }
#
# resource "kubernetes_service" "service" {
#   metadata {
#     name      = var.application
#     namespace = data.kubernetes_namespace.namespace.metadata[0].name
#   }
#
#   spec {
#     selector = {
#       app = var.application
#     }
#
#     port {
#       port        = 80
#       target_port = 8080
#     }
#
#     type = "ClusterIP"
#   }
# }
#
# resource "kubernetes_deployment" "deployment" {
#   metadata {
#     name      = var.application
#     namespace = data.kubernetes_namespace.namespace.metadata[0].name
#
#     labels = {
#       app = var.application
#     }
#   }
#
#   spec {
#     replicas = 3
#
#     selector {
#       match_labels = {
#         app = var.application
#       }
#     }
#
#     template {
#       metadata {
#         labels = {
#           app = var.application
#         }
#       }
#
#       spec {
#         image_pull_secrets {
#           name = data.kubernetes_secret.ghcr_secret.metadata[0].name
#         }
#
#         container {
#           name  = var.application
#           image = var.image
#
#           port {
#             container_port = 8080
#           }
#
#           image_pull_policy = "Always"
#
#           env {
#             name  = "SPRING_PROFILES_ACTIVE"
#             value = "epsilon"
#           }
#         }
#       }
#     }
#   }
# }