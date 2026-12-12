# Kube Config

This repository holds the entire infrastructure of the kubernetes cluster and is used by FluxCD to maintain and deploy it.

## Common Commands

**Encrypt a Kubernetes Secret:**

```sh
sops --encrypt secret.yaml > secret.sops.yaml
```

**Edit a SOPS secret:**

```sh
sops edit secret.sops.yaml
```

**Reconcile Flux:**

```sh
flux reconcile kustomization flux-system --with-source
```

**Pull helm chart:**

```sh
helm pull oci://registry.com/example --untar
```

**Port forward the Flux Web UI to your local machine:**

```sh
kubectl port-forward svc/flux-operator -n flux-system 9080:9080
```

**Port forward a database to your local machine:**

```sh
kubectl port-forward -n NAMESPACE svc/postgres-rw 25432:5432
```

**Port forward Grafana to your local machine:**

```sh
kubectl -n monitoring port-forward svc/grafana 3000:80
```

## TODO

- **CrowdSec**: add in-cluster CrowdSec (AppSec) and the Traefik `crowdsec-bouncer` plugin + middleware + bouncer key on all entrypoints.
- **Node metrics**: add prometheus node exporter. Primarily for monitoring disk space.
- **Ipv6**: complete IPv6 setup for the cluster.
- **Gateway**: move gateway to nixos host.
- **Unified logs**: add _something_ to unify logs from all services. Should be minimal and fast.
- **Move services to cluster**:
  - **Syncthing**
  - **Immich**
  - **Ollama**
  - **Jellyfin**
