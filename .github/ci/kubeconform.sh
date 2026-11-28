#!/usr/bin/env bash
# helm template every chart with each ci/*-values.yaml, then validate with kubeconform (CRDs from the datreeio catalog).
set -euo pipefail
for chart in charts/*/; do
  [ "$(yq -r .type "$chart/Chart.yaml")" = library ] && continue
  helm dependency build "$chart" >/dev/null
  for values in "$chart"ci/*-values.yaml; do
    echo "== $chart $values"
    helm template test "$chart" -f "$values" \
      | kubeconform -strict -summary -kubernetes-version 1.33.0 \
          -schema-location default \
          -schema-location "https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/{{.Group}}/{{.ResourceKind}}_{{.ResourceAPIVersion}}.json"
  done
done
