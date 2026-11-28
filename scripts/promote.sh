#!/usr/bin/env bash
# promote.sh <env> <image_tag>
# Rewrites the image tag in overlays/<env>/kustomization.yaml, commits and pushes.
# Prints the new commit SHA on the last line (used by Jenkins for rollback).
set -euo pipefail

ENV_NAME="${1:?env (sit|uat|preprod) required}"
TAG="${2:?image tag required}"
FILE="overlays/${ENV_NAME}/kustomization.yaml"

[ -f "$FILE" ] || { echo "no such overlay: $FILE" >&2; exit 1; }

sed -i -E "s|^(\s*newTag:).*|\1 ${TAG}|" "$FILE"

git config user.email "${GIT_AUTHOR_EMAIL:-jenkins@ci.local}"
git config user.name  "${GIT_AUTHOR_NAME:-jenkins}"
git add "$FILE"
git diff --cached --quiet && { echo "tag already ${TAG} in ${ENV_NAME}; nothing to do" >&2; git rev-parse HEAD; exit 0; }
git commit -q -m "deploy(${ENV_NAME}): demo-app ${TAG}"
git push -q origin HEAD:main
git rev-parse HEAD
