#!/usr/bin/env bash
# Operators needed by the chart tests on kind: CloudNativePG, External Secrets
# and the password generator used by cnpg-cluster.
set -euo pipefail

: "${CNPG_CHART_VERSION:?}" "${ESO_CHART_VERSION:?}"

helm repo add cnpg https://cloudnative-pg.github.io/charts --force-update >/dev/null
helm repo add external-secrets https://charts.external-secrets.io --force-update >/dev/null

helm upgrade --install cnpg cnpg/cloudnative-pg --version "$CNPG_CHART_VERSION" \
  -n cnpg-system --create-namespace --wait --timeout 5m
helm upgrade --install external-secrets external-secrets/external-secrets --version "$ESO_CHART_VERSION" \
  -n external-secrets --create-namespace --wait --timeout 5m

# The ESO webhook may need a few seconds after its pod is ready.
for i in 1 2 3 4 5 6; do
  kubectl apply -f "$(dirname "$0")/password-generator.yaml" && exit 0
  sleep 10
done
exit 1
