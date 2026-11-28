#!/usr/bin/env bash
# rollback.sh <commit_sha>
# Reverts a promotion commit in Git. ArgoCD then syncs the cluster back to the
# previous stable image tag. Git stays the source of truth, so the rollback is
# audited and survives ArgoCD selfHeal (a plain `kubectl rollout undo` would not).
set -euo pipefail

SHA="${1:?commit sha to revert required}"

git config user.email "${GIT_AUTHOR_EMAIL:-jenkins@ci.local}"
git config user.name  "${GIT_AUTHOR_NAME:-jenkins}"
git pull -q --rebase origin main
git revert --no-edit "$SHA"
git push -q origin HEAD:main
echo "reverted ${SHA}; ArgoCD will sync the previous stable version"
