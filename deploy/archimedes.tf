variable "application_archimedes" {
  description = "Name of application"
  type        = string
  default     = "archimedes"
}

variable "image_archimedes" {
  description = "Docker image for the application"
  type        = string
  default     = "ghcr.io/saintpaulrosario/archimedes-main:0.0.1-snapshot"
}

variable "archimedes_node_port" {
  description = "External NodePort for Pope"
  type        = number
  default     = null
}

resource "kubernetes_service_v1" "service_archimedes" {
  metadata {
    name      = var.application_archimedes
    namespace = data.kubernetes_namespace.namespace.metadata[0].name
  }

  spec {
    selector = {
      app = var.application_archimedes
    }

    port {
      name        = "http"
      port        = 80
      target_port = 8080
      node_port   = var.archimedes_node_port
      protocol    = "TCP"
    }

    type = "NodePort"
  }
}

resource "kubernetes_deployment" "deployment_archimedes" {
  metadata {
    name      = var.application_archimedes
    namespace = data.kubernetes_namespace.namespace.metadata[0].name

    labels = {
      app = var.application_archimedes
    }
  }

  spec {
    replicas = 3

    selector {
      match_labels = {
        app = var.application_archimedes
      }
    }

    template {
      metadata {
        labels = {
          app = var.application_archimedes
        }
      }

      spec {
        image_pull_secrets {
          name = data.kubernetes_secret.ghcr_secret.metadata[0].name
        }

        container {
          name  = var.application_archimedes
          image = var.image_archimedes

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
          env {
            name  = "SPRING_CONFIG_IMPORT"
            value = "configserver:http://thales"
          }
          env {
            name  = "EUREKA_CLIENT_SERVICEURL_DEFAULTZONE"
            value = "http://pope/eureka/"
          }
        }
      }
    }
  }
}