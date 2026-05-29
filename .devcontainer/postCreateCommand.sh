#!/usr/bin/env bash
set -e

terraform version
ansible --version
aws --version
gcloud version
vultr-cli version || true
kubectl version --client=true || true
helm version || true
codex --version || true

echo "Dev container is ready."
