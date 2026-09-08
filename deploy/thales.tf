variable "thales" {
  description = "name of application"
  type = string
  default = "thales"
  sensitive = true
}

variable "selassie_image" {
  description = "name of application"
  type = string
  default = "ghcr.io/marielsoftwares/selassie:0.0.1-snapshot"
  sensitive = true
}

# Deployment of the app
resource "kubernetes_deployment" "selassie" {
  metadata {
    name      = var.thales
    namespace = var.namespace
    labels = {
      app = var.thales
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = var.thales
      }
    }

    template {
      metadata {
        labels = {
          app = var.thales
        }
      }

      spec {
        image_pull_secrets {
          name = kubernetes_secret.ghcr.metadata[0].name
        }

        container {
          name  = var.thales
          image =  var.selassie_image

          port {
            container_port = 8080
          }

          image_pull_policy = "Always"
          env {
            name  = "SPRING_PROFILES_ACTIVE"
            value = "dev"
          }
        }
      }
    }
  }

  // depends_on = [kubernetes_deployment.maria]
}

# Service to expose the app internally
resource "kubernetes_service" "name" {
  metadata {
    name      = var.thales
    namespace = var.namespace
  }

  spec {
    selector = {
      app = var.thales
    }

    port {
      port        = 80
      target_port = 8080
    }

    type = "ClusterIP"
  }
}