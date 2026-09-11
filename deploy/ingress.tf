

# Install ingress-nginx Helm chart in ingress-nginx namespace
resource "helm_release" "nginx_ingress" {
  name             = "ingress-nginx"
  repository       = "https://kubernetes.github.io/ingress-nginx"
  chart            = "ingress-nginx"
  namespace        = data.kubernetes_namespace
  create_namespace = true

  set =[
    {
      name  = "controller.service.type"
      value = "LoadBalancer"
    }
  ]
}

# Get LoadBalancer IP from ingress-nginx-controller service
data "kubernetes_service" "nginx_ingress" {
  metadata {
    name      = "ingress-nginx-controller"
    namespace = data.kubernetes_namespace.namespace
  }

  depends_on = [helm_release.nginx_ingress]
}




//Ingress resource pointing to your service with a real host
resource "kubernetes_ingress_v1" "ingress" {
  metadata {
    name      = "ingress"
    namespace = data.kubernetes_namespace.namespace
    annotations = {
      "kubernetes.io/ingress.class"                = "nginx"
      "nginx.ingress.kubernetes.io/rewrite-target" = "/$2"
    }
  }

  spec {
    rule {
      //host = var.api_domain_name
      http {
        path {
          path      = "/api(/|$)(.*)"
          path_type = "ImplementationSpecific"
          backend {
            service {
              name = kubernetes_service.service_archimedes.metadata[0].name
              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
  depends_on = [data.kubernetes_service.nginx_ingress]
}

# resource "kubernetes_ingress_v1" "ui" {
#   metadata {
#     name      = "ui-ingress"
#     namespace = kubernetes_namespace.development.metadata[0].name
#     annotations = {
#       "kubernetes.io/ingress.class" = "nginx"
#     }
#   }
#
#   spec {
#     rule {
#       //host = var.ui_domain_name
#       http {
#         path {
#           path      = "/"
#           path_type = "Prefix"
#
#           backend {
#             service {
#               name = kubernetes_service.mariel.metadata[0].name
#               port {
#                 number = 80
#               }
#             }
#           }
#         }
#       }
#     }
#   }
# }

