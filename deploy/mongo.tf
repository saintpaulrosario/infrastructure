resource "helm_release" "mongo" {
  name       = "mongodb"
  repository = "https://charts.bitnami.com/bitnami"
  chart      = "mongodb"
  version    = "19.2.0"
  namespace  = var.namespace

  # Architecture must be "replicaset"

  set = [
    {
      name  = "architecture"
      value = "replicaset"
    },

    {
      name  = "replicaCount"
      value = "3"
    },
     {
      name  = "auth.enabled"
      value = "true"
    },

    {
      name  = "auth.rootUser"
      value = "maria"
    },

    {
      name  = "arbiter.enabled"
      value = "false"
    },

    {
      name  = "auth.rootPassword"
      value = "saintpaulrosario"
    },
    {
      name  = "persistence.enabled"
      value = "true"
    },
    {
      name  = "service.type"
      value = "NodePort"
    },
    {
      name  = "service.nodePorts.mongo"
      value = "31717"
    }

  ]
}