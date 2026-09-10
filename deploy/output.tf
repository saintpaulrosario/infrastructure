output "vault_token" {
  description = "Vault root token"
  value       = var.vault_token
  sensitive   = true
}

output "vault_service" {
  description = "Vault Kubernetes service"
  value       = "vault.${var.namespace}.svc.cluster.local:8200"
}


output "root_token" {
  value     = local.vault_init["root_token"]
  sensitive = true
}