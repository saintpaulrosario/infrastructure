variable "application" {
  description = "name of application"
  type = string
  default = "thales"
  sensitive = false
}

variable "image" {
  description = "name of application"
  type = string
  default = "ghcr.io/saintpaulrosario/thales:0.0.1-snapshot"
  sensitive = false
}

# Deployment of the app
resource "kubernetes_deployment" "deployment" {
  metadata {
    name      = var.application
    namespace = var.namespace
    labels = {
      app = var.application
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = var.application
      }
    }

    template {
      metadata {
        labels = {
          app = var.application
        }
      }

      spec {
        image_pull_secrets {
          name = kubernetes_secret.ghcr_secret.metadata[0].name
        }

        container {
          name  = var.application
          image =  var.image

          port {
            container_port = 8080
          }

          image_pull_policy = "Always"
          env {
            name  = "SPRING_PROFILES_ACTIVE"
            value = "epsilon"
          }
        }
      }
    }
  }
}
