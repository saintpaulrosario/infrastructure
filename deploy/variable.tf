variable "namespace" {
  description = "namespace for current repo. example alpah"
  type = string
  default = "alpha"
  sensitive = false
}

variable "ghcr_username" {
  type      = string
  default = "saintpaulrosario"
  sensitive = true
}

# variable "ghcr_secret" {
#   type        = string
#   default     = ""
#   sensitive   = true
#   description = "Variable for the GHCR secret"
# }
