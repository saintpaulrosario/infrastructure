variable "application_thales" {
  description = "Name of application"
  type        = string
  default     = "thales"
}

variable "image_thales" {
  description = "Docker image for the application"
  type        = string
  default     = "ghcr.io/saintpaulrosario/thales-main:0.0.1-snapshot"
}

variable "thales_node_port" {
  description = "External NodePort for Thales"
  type        = number
  default     = 30080
}

resource "kubernetes_service" "service_thales" {
  metadata {
    name      = var.application_thales
    namespace = data.kubernetes_namespace.namespace.metadata[0].name
  }

  spec {
    selector = {
      app = var.application_thales
    }

    port {
      name        = "http"
      port        = 80
      target_port = 8080
      node_port   = var.thales_node_port
      protocol    = "TCP"
    }

    type = "NodePort"
  }
}

resource "kubernetes_deployment" "deployment_thales" {
  metadata {
    name      = var.application_thales
    namespace = data.kubernetes_namespace.namespace.metadata[0].name

    labels = {
      app = var.application_thales
    }
  }

  spec {
    replicas = 3

    selector {
      match_labels = {
        app = var.application_thales
      }
    }

    template {
      metadata {
        labels = {
          app = var.application_thales
        }
      }

      spec {
        image_pull_secrets {
          name = data.kubernetes_secret.ghcr_secret.metadata[0].name
        }

        container {
          name  = var.application_thales
          image = var.image_thales

          image_pull_policy = "Always"

          port {
            name           = "http"
            container_port = 8080
            protocol       = "TCP"
          }

          env {
            name  = "SPRING_PROFILES_ACTIVE"
            value = "default"
          }
        }
      }
    }
  }
}