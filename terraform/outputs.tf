output "application_name" {
  value = argocd_application.demo_namespace.metadata[0].name
}

output "application_sync_status" {
  value = argocd_application.demo_namespace.status[0].sync[0].status
}
