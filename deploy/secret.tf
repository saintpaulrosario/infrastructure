resource "kubernetes_secret" "ghcr" {
  metadata {
    name = var.ghcr_token
    namespace = var.namespace
  }
  type = "kubernetes.io/dockerconfigjson"
  data = {
    ".dockerconfigjson" = jsonencode({
      "auths" = {
        "https://ghcr.io" = {
          "auth" :  base64encode("moriatu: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")
        }
      }
    })
  }
}
