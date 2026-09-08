variable "namespace" {
  description = "namespace for current repo. example alpah"
  type = string
  default = "alpha"
  sensitive = false
}

variable "ghcr_token" {
  description = "ghcr_token"
  type = string
  default = "ghcr_token"
  sensitive = false
}