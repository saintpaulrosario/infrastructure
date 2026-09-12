variable "application_kris" {
  description = "Name of application"
  type        = string
  default     = "kris"
}

variable "image_kris" {
  description = "Docker image for the application"
  type        = string
  default     = "ghcr.io/saintpaulrosario/kris-main:0.0.5"
}

variable "kris_node_port" {
  description = "External NodePort for kris"
  type        = number
  default     = null
}

resource "kubernetes_service_v1" "service_kris" {
  metadata {
    name      = var.application_kris
    namespace = data.kubernetes_namespace.namespace.metadata[0].name
  }

  spec {
    selector = {
      app = var.application_kris
    }

    port {
      name        = "http"
      port        = 80
      target_port = 8080
      node_port   = var.kris_node_port
      protocol    = "TCP"
    }

    type = "NodePort"
  }
}

resource "kubernetes_deployment_v1" "deployment_kris" {
  metadata {
    name      = var.application_kris
    namespace = data.kubernetes_namespace.namespace.metadata[0].name

    labels = {
      app = var.application_kris
    }
  }

  spec {
    replicas = 3

    selector {
      match_labels = {
        app = var.application_kris
      }
    }

    template {
      metadata {
        labels = {
          app = var.application_kris
        }
      }

      spec {
        image_pull_secrets {
          name = data.kubernetes_secret.ghcr_secret.metadata[0].name
        }

        container {
          name  = var.application_kris
          image = var.image_kris

          image_pull_policy = "Always"

          port {
            name           = "http"
            container_port = 8080
            protocol       = "TCP"
          }

          env {
            name  = "SPRING_PROFILES_ACTIVE"
            value = "alpha"
          }
        }
      }
    }
  }
}