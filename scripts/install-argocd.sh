#!/usr/bin/env bash
set -e

NAMESPACE="argocd"
VERSION="v2.14.3"

echo "==> Creating namespace ${NAMESPACE}..."
kubectl create namespace ${NAMESPACE} --dry-run=client -o yaml | kubectl apply -f -

echo "==> Installing ArgoCD ${VERSION}..."
kubectl apply -n ${NAMESPACE} -f "https://raw.githubusercontent.com/argoproj/argo-cd/${VERSION}/manifests/install.yaml"

echo "==> Waiting for ArgoCD server to be ready..."
kubectl rollout status deployment/argocd-server -n ${NAMESPACE} --timeout=120s

echo "==> Patching argocd-server service to NodePort for local access..."
kubectl patch svc argocd-server -n ${NAMESPACE} -p '{"spec": {"type": "NodePort"}}'

echo ""
echo "==> ArgoCD is ready!"
echo ""
echo "Get the initial admin password:"
echo "  kubectl get secret argocd-initial-admin-secret -n argocd -o jsonpath='{.data.password}' | base64 -d && echo"
echo ""
echo "Access the UI at: https://localhost:$(kubectl get svc argocd-server -n argocd -o jsonpath='{.spec.ports[?(@.port==443)].nodePort}')"
echo ""
echo "Or port-forward:"
echo "  kubectl port-forward svc/argocd-server -n argocd 8080:443"
echo "  Then open: https://localhost:8080"
