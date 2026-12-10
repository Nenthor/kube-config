# Kube Config

This repository holds the entire infrastructure of the kubernetes cluster and is used by Flux (via the Flux Operator) to maintain and deploy it.

## Specific Documentation

- [Setup](docs/setup.md)

## Common Commands

**Encrypt a Kubernetes Secret:**

```sh
sops --encrypt secret.yaml > secret.sops.yaml
```

**Check Flux:**

```sh
flux get all -A
flux reconcile kustomization flux-system --with-source
```

**Pull helm chart**

```sh
helm pull oci://registry.com/example --untar
```

**Restart a service:**

```sh
kubectl rollout restart deployment <SERVICE> -n <NAMESPACE>
```

**Port forward the Flux Web UI to your local machine:**

```sh
kubectl port-forward svc/flux-operator -n flux-system 9080:9080
```

**Port forward the database to your local machine:**

```sh
kubectl port-forward -n cnpg-database svc/postgres-rw 5432:5432
```

**Port forward Prometheus to your local machine:**

```sh
kubectl port-forward -n monitoring svc/prometheus-operated 9090:9090
```

**Port forward Grafana to your local machine:**

```sh
kubectl -n monitoring port-forward svc/grafana 3000:80
```

**Get latest version of a helm chart:**

```sh
helm show chart oci://ghcr.io/grafana-community/helm-charts/loki
```

## Notes / TODO

Remaining migration work from the legacy Argo CD setup:

- **SearXNG**: add `apps/searxng` (`search.home.nentwich.dev`). Open WebUI already points `SEARXNG_QUERY_URL` at it, so web search is broken until then.
- **infra-bot**: add `apps/infra-bot` (`git.nentwich.dev/nentwich/infra-bot`) incl. its registry pull secret.
- **CrowdSec**: add in-cluster CrowdSec (AppSec) and the Traefik `crowdsec-bouncer` plugin + middleware + bouncer key on the HTTPS entrypoints. The gateway side (`gateway/crowdsec-*.yaml`) already exists.
- **Node metrics** (maybe later): node-exporter for node disk/inode/memory metrics; currently VictoriaMetrics only scrapes kubelet, kube-state-metrics and trivy-operator.
- **Docs**: update `docs/setup.md` (still references Argo CD and sealed-secrets) and migrate the database, Forgejo runner and Talos setup docs.

## Helpful Links

- schema.yaml: https://github.com/datreeio/CRDs-catalog
