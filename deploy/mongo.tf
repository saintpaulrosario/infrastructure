# resource "helm_release" "mongo" {
#   name       = "mongodb"
#   repository = "https://charts.bitnami.com/bitnami"
#   chart      = "mongodb"
#   version    = "15.0.0"
#   namespace  = var.namespace
#
#   # Architecture must be "replicaset"
#   set {
#     name  = "architecture"
#     value = "replicaset"
#   }
#
#   # Number of replica members
#   set {
#     name  = "replicaCount"
#     value = "3"
#   }
#
#   # Auth config
#   set {
#     name  = "auth.enabled"
#     value = "true"
#   }
#
#   set {
#     name  = "auth.rootUser"
#     value = "maria"
#   }
#   set {
#     name  = "arbiter.enabled"
#     value = "false"
#   }
#
#   set {
#     name  = "auth.rootPassword"
#     value = "Aliatu_allah_wa_barakatihi"
#   }
#
#   # Persistence disabled (for demo/testing)
#   set {
#     name  = "persistence.enabled"
#     value = "true"
#   }
#
#   # Expose via NodePort (for external access)
#   set {
#     name  = "service.type"
#     value = "NodePort"
#   }
#
#   set {
#     name  = "service.nodePorts.mongo"
#     value = "31717"
#   }
# }