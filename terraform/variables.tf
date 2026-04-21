variable "argocd_server_addr" {
  description = "ArgoCD server address (host:port)"
  type        = string
  default     = "localhost:32092"
}

variable "argocd_username" {
  description = "ArgoCD admin username"
  type        = string
  default     = "admin"
}

variable "argocd_password" {
  description = "ArgoCD admin password"
  type        = string
  sensitive   = true
}

variable "git_repo_url" {
  description = "Git repository URL containing the app manifests"
  default     = "https://github.com/kevineor/argocd-demo"
  type        = string
}

variable "git_revision" {
  description = "Git branch, tag, or commit SHA to sync"
  type        = string
  default     = "master"
}
