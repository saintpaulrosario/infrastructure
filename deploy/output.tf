output "vault_service" {
  description = "Vault Kubernetes service"
  value       = "vault.${var.namespace}.svc.cluster.local:8200"
}


