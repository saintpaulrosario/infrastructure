resource "kubernetes_secret" "ghcr_secret" {
  metadata {
    name = "ghcr-secret"
    namespace = var.namespace
  }
  type = "kubernetes.io/dockerconfigjson"
  data = {
    ".dockerconfigjson" = jsonencode({
      "auths" = {
        "https://ghcr.io" = {
          "auth" :  base64encode(
            "${var.ghcr_username}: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"
          )
        }
      }
    })
  }
}


# resource "kubernetes_secret" "ghcr_token" {
#   metadata {
#     name      = "ghcr-token"
#     namespace = "default"
#   }
#
#   type = "Opaque"
#
#   data = {
#     username = "saintpaulrosario"
#     token    = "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"
#   }
# }
