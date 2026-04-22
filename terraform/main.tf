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


locals {
  app_content_hash = sha256(join("", [
    for f in sort(fileset("${path.module}/../apps/demo-namespace", "**")) :
    filesha256("${path.module}/../apps/demo-namespace/${f}")
  ]))
}

resource "terraform_data" "app_content" {
  input = local.app_content_hash

  lifecycle {
    action_trigger {
      events  = [after_create, after_update]
      actions = [action.argocd_application_sync.demo_namespace]
    }
  }
}

action "argocd_application_sync" "demo_namespace" {
  config {
    app_name = argocd_application.demo_namespace.metadata[0].name
    revision = var.git_revision
    prune    = true
    wait     = true
    timeout  = 300
  }
}
