# kinops Helm charts

Helm charts used by kinops.

## Charts

| Chart | What |
|---|---|
| [app-template](charts/app-template) | Deploy any app (Deployment, StatefulSet, CronJob...) from values |
| [cnpg-cluster](charts/cnpg-cluster) | PostgreSQL cluster, databases and backups with CloudNativePG |
| [common](charts/common) | Library chart used by app-template |

## Use

```bash
helm install my-app oci://ghcr.io/kinopshq/charts/app-template --version 0.1.0 -f values.yaml
```

```bash
helm install my-db oci://ghcr.io/kinopshq/charts/cnpg-cluster --version 0.1.0 -f values.yaml
```

As a dependency:

```yaml
dependencies:
  - name: cnpg-cluster
    repository: oci://ghcr.io/kinopshq/charts
    version: 0.1.0
```

Versions: [releases](https://github.com/kinopshq/helm-charts/releases).

cnpg-cluster needs the CloudNativePG operator and External Secrets with the `password-cluster-generator` ClusterGenerator.

## Contribute

One PR per change, conventional commits (`feat(cnpg-cluster): ...`, `fix(app-template): ...`).

CI lints the changed charts, renders them with `helm template` and validates them with kubeconform.

On merge, release-please opens a release PR. Merging it publishes the chart.

## License

Apache-2.0
