variable "mariadb_architecture" {
  type        = string
  description = "Deployment architecture: standalone or replication"
  default     = "replication"
}

variable "mariadb_root_password" {
  type        = string
  description = "Root password for MariaDB"
  default = "saintpaulrosario"
  sensitive   = true
}

variable "mariadb_user_password" {
  type        = string
  description = "Password for custom MariaDB user"
  default = "saintpaulrosario"
  sensitive   = true
}

variable "mariadb_replication_password" {
  type      = string
  sensitive = true
}

resource "helm_release" "maria" {
  name       = "mariadb"
  namespace  = var.namespace
  repository = "https://charts.bitnami.com/bitnami"
  chart      = "mariadb"
  version    = "27.1.0"
  timeout    = 1200

  set = [
    {
      name  = "architecture"
      value = var.mariadb_architecture
    },
    {
      name  = "auth.rootPassword"
      value = var.mariadb_root_password
    },
    {
      name  = "auth.username"
      value = "maria"
    },
    {
      name  = "auth.password"
      value = var.mariadb_user_password
    },
    {
      name  = "auth.database"
      value = "mariel"
    },
    {
      name  = "primary.persistence.enabled"
      value = "true"
    },
    {
      name  = "primary.persistence.size"
      value = "2Gi"
    },
    {
      name  = "secondary.replicaCount"
      value = "1"
    },
    {
      name  = "secondary.persistence.enabled"
      value = "true"
    },
    {
      name  = "secondary.persistence.size"
      value = "2Gi"
    },
    {
      name  = "service.type"
      value = "NodePort"
    },
    {
      name  = "service.nodePorts.mysql"
      value = "31306"
    },
    {
      name  = "auth.replicationPassword"
      value = var.mariadb_replication_password
    },
    {
      name  = "primary.service.type"
      value = "NodePort"
    },
    {
      name  = "secondary.service.type"
      value = "NodePort"
    },
    {
      name  = "secondary.service.nodePorts.mysql"
      value = "31307"
    }
  ]
}