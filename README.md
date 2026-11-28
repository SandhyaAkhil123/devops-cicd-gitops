# devops-cicd-gitops

Desired state for `demo-app` in SIT, UAT and Pre-Prod. ArgoCD watches this repo.

- `base/` – Deployment (probes, rolling update, resource limits) and Service
- `overlays/<env>/` – per-environment config (ConfigMap values, replicas, ports) and the image tag
- `argocd/applications.yaml` – one ArgoCD Application per environment
- `scripts/promote.sh` – used by Jenkins to change an overlay's image tag
- `scripts/rollback.sh` – used by Jenkins to revert a bad promotion

Only `newTag` in an overlay changes between releases. Same image, three environments.
