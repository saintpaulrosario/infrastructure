variable "application_pope" {
  description = "Name of application"
  type        = string
  default     = "pope"
}

variable "image_pope" {
  description = "Docker image for the application"
  type        = string
  default     = "ghcr.io/saintpaulrosario/pope-main:0.0.1-snapshot"
}

variable "pope_node_port" {
  description = "External NodePort for Pope"
  type        = number
  default     = 30081
}

resource "kubernetes_service" "service_pope" {
  metadata {
    name      = var.application_pope
    namespace = data.kubernetes_namespace.namespace.metadata[0].name
  }

  spec {
    selector = {
      app = var.application_pope
    }

    port {
      name        = "http"
      port        = 80
      target_port = 8080
      node_port   = var.pope_node_port
      protocol    = "TCP"
    }

    type = "NodePort"
  }
}

resource "kubernetes_deployment" "deployment_pope" {
  metadata {
    name      = var.application_pope
    namespace = data.kubernetes_namespace.namespace.metadata[0].name

    labels = {
      app = var.application_pope
    }
  }

  spec {
    replicas = 3

    selector {
      match_labels = {
        app = var.application_pope
      }
    }

    template {
      metadata {
        labels = {
          app = var.application_pope
        }
      }

      spec {
        image_pull_secrets {
          name = data.kubernetes_secret.ghcr_secret.metadata[0].name
        }

        container {
          name  = var.application_pope
          image = var.image_pope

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