variable "namespace" {
  description = "namespace for current repo. example alpah"
  type = string
  default = "main"
  sensitive = false
}

variable "ghcr_username" {
  type      = string
  default = "saintpaulrosario"
  sensitive = true
}

variable "api_domain_name" {
  description = "namespace for current repo. example alpah"
  type = string
  default = "local.api.marielsoftwares.org"
  sensitive = false
}
# variable "ghcr_secret" {
#   type        = string
#   default     = ""
#   sensitive   = true
#   description = "Variable for the GHCR secret"
# }
