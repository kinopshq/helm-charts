#!/usr/bin/env bash
# Wait for the operator resources created by the charts (helm --wait ignores them).
set -euo pipefail

wait_all() { # <resource> <condition>
  local ns
  for ns in $(kubectl get "$1" -A -o jsonpath='{.items[*].metadata.namespace}' | tr ' ' '\n' | sort -u); do
    kubectl -n "$ns" wait "$1" --all --for="$2" --timeout=600s
  done
}

wait_all externalsecrets.external-secrets.io condition=Ready
wait_all clusters.postgresql.cnpg.io condition=Ready
wait_all databases.postgresql.cnpg.io jsonpath='{.status.applied}'=true

# Every pod must be running.
kubectl get pods -A --no-headers | awk '$4 != "Running" && $4 != "Completed" {bad=1; print} END {exit bad}'
kubectl get clusters.postgresql.cnpg.io,databases.postgresql.cnpg.io,externalsecrets.external-secrets.io -A
