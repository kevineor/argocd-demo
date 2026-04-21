resource "argocd_application" "demo_namespace" {
  metadata {
    name      = "demo-namespace"
    namespace = "argocd"
  }

  spec {
    project = "default"

    source {
      repo_url        = var.git_repo_url
      target_revision = var.git_revision
      path            = "apps/demo-namespace"
    }

    destination {
      server    = "https://kubernetes.default.svc"
      namespace = "argocd"
    }

    sync_policy {
      automated {
        prune     = true
        self_heal = true
      }

      sync_options = ["CreateNamespace=true"]
    }
  }
}
