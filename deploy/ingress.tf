#
#
# # Create namespace for ingress-nginx
# resource "kubernetes_namespace" "ingress" {
#   metadata {
#     name = "ingress-nginx"
#   }
# }
#
# # Install ingress-nginx Helm chart in ingress-nginx namespace
# resource "helm_release" "nginx_ingress" {
#   name             = "ingress-nginx"
#   repository       = "https://kubernetes.github.io/ingress-nginx"
#   chart            = "ingress-nginx"
#   namespace        = data.kubernetes_namespace.namespace
#   create_namespace = false
#
#   set {
#     name  = "controller.service.type"
#     value = "LoadBalancer"
#   }
# }
#
# # Get LoadBalancer IP from ingress-nginx-controller service
# data "kubernetes_service" "nginx_ingress" {
#   metadata {
#     name      = "ingress-nginx-controller"
#     namespace = kubernetes_namespace.ingress.metadata[0].name
#   }
#
#   depends_on = [helm_release.nginx_ingress]
# }
#
#
#
#
# //Ingress resource pointing to your service with a real host
# resource "kubernetes_ingress_v1" "ingress" {
#   metadata {
#     name      = "ingress"
#     namespace = data.kubernetes_namespace.namespace
#     annotations = {
#       "kubernetes.io/ingress.class"                = "nginx"
#       "nginx.ingress.kubernetes.io/rewrite-target" = "/$2"
#     }
#   }
#
#   spec {
#     rule {
#       //host = var.api_domain_name
#       http {
#         path {
#           path      = "/wulu(/|$)(.*)"
#           path_type = "ImplementationSpecific"
#           backend {
#             service {
#               name = kubernetes_service.wulu.metadata[0].name
#               port {
#                 number = 80
#               }
#             }
#           }
#         }
#         path {
#           path      = "/ali(/|$)(.*)"
#           path_type = "ImplementationSpecific"
#           backend {
#             service {
#               name = kubernetes_service.wulu.metadata[0].name
#               port {
#                 number = 80
#               }
#             }
#           }
#         }
#         path {
#           path      = "/dja(/|$)(.*)"
#           path_type = "ImplementationSpecific"
#           backend {
#             service {
#               name = kubernetes_service.dja.metadata[0].name
#               port {
#                 number = 80
#               }
#             }
#           }
#         }
#         path {
#           path      = "/selassie(/|$)(.*)"
#           path_type = "ImplementationSpecific"
#           backend {
#             service {
#               name = kubernetes_service.selassie.metadata[0].name
#               port {
#                 number = 80
#               }
#             }
#           }
#         }
#         path {
#           path      = "/tenin(/|$)(.*)"
#           path_type = "ImplementationSpecific"
#           backend {
#             service {
#               name = kubernetes_service.tenin.metadata[0].name
#               port {
#                 number = 80
#               }
#             }
#           }
#         }
#       }
#     }
#   }
#   depends_on = [data.kubernetes_service.nginx_ingress]
# }
#
# # resource "kubernetes_ingress_v1" "ui" {
# #   metadata {
# #     name      = "ui-ingress"
# #     namespace = kubernetes_namespace.development.metadata[0].name
# #     annotations = {
# #       "kubernetes.io/ingress.class" = "nginx"
# #     }
# #   }
# #
# #   spec {
# #     rule {
# #       //host = var.ui_domain_name
# #       http {
# #         path {
# #           path      = "/"
# #           path_type = "Prefix"
# #
# #           backend {
# #             service {
# #               name = kubernetes_service.mariel.metadata[0].name
# #               port {
# #                 number = 80
# #               }
# #             }
# #           }
# #         }
# #       }
# #     }
# #   }
# # }
#
