# Excalidraw - Hardened Debian 13 (trixie-slim) Whiteboard

[![Daily CI](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/excalidraw-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/excalidraw-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17210/badge)](https://www.bestpractices.dev/projects/17210)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fexcalidraw%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fexcalidraw%2Fsupply-chain.json)](https://github.com/dgcosenza/excalidraw-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fexcalidraw%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/excalidraw-docker?label=version&logo=github)](https://github.com/dgcosenza/excalidraw-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/excalidraw-docker?label=released&logo=github)](https://github.com/dgcosenza/excalidraw-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/excalidraw-docker?logo=github)](https://github.com/dgcosenza/excalidraw-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/excalidraw?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/excalidraw)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/excalidraw/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/excalidraw)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker/pkgs/container/excalidraw)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/excalidraw-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/excalidraw/excalidraw/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/excalidraw-docker?logo=github)](https://github.com/dgcosenza/excalidraw-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Cloud, Docs & Files):** Self-hosted collaborative virtual whiteboard for sketching hand-drawn architecture diagrams, wireframes, and flowcharts directly in the browser.

A hardened, rootless, read-only-rootfs-compatible **Excalidraw** collaborative whiteboard image built from official upstream source and served by minimal **NGINX** on **Debian 13 (`trixie-slim`)** (zero Node.js in runtime) - maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/excalidraw`](https://hub.docker.com/r/dgcosenza/excalidraw)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/excalidraw`](https://github.com/dgcosenza/excalidraw-docker/pkgs/container/excalidraw) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/excalidraw`](https://gitlab.com/dgcosenza/containers/container_registry/13089847) (identical signed digest)
- **Source Repository:** [`dgcosenza/excalidraw-docker`](https://github.com/dgcosenza/excalidraw-docker)

## Overview

`dgcosenza/excalidraw` is a drop-in replacement for `excalidraw/excalidraw` on port `80/tcp`. It compiles the official Excalidraw web app from tagged upstream source in an isolated Node builder stage and copies only the static production bundle into a hardened non-root `debian:13.8-slim` + `nginx-light` runtime with security headers, gzip compression, `/healthz` liveness endpoint, and `tini` PID 1.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Excalidraw | `0.18.1` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 61.3 MB, arm64: 168.2 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/excalidraw@sha256:da0313d742894636f42d8bce4e2a1fefad85deda2e781b063252a94331c7ea6c` |
| GHCR mirror | `ghcr.io/dgcosenza/excalidraw@sha256:da0313d742894636f42d8bce4e2a1fefad85deda2e781b063252a94331c7ea6c` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/excalidraw@sha256:da0313d742894636f42d8bce4e2a1fefad85deda2e781b063252a94331c7ea6c` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (22 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/excalidraw`), **GHCR** (`ghcr.io/dgcosenza/excalidraw`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/excalidraw`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `0.18.1`) | Moving | Latest verified build for that Excalidraw release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Read-only rootfs non-root HTTP + header smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Read-only rootfs non-root HTTP + header smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` (`mkdir -p ./data && chown 1000:1000 ./data`) before `docker compose up -d`.

```bash
docker run -d --name excalidraw --restart unless-stopped \
  --read-only --tmpfs /tmp/nginx:uid=1000,gid=1000 \
  --cap-drop ALL --cap-add NET_BIND_SERVICE \
  -p 127.0.0.1:8080:80 \
  dgcosenza/excalidraw:latest
```

Open `http://127.0.0.1:8080/`.

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/excalidraw-docker/blob/main/docker-compose.example.yml).

## Configuration

Excalidraw is a client-side static web application: drawings live locally in the browser unless exported.

| Setting | Value |
| --- | --- |
| Port | `80/tcp` (internal NGINX listener) |
| User | `excalidraw` (`UID/GID 1000:1000`, `cap_net_bind_service=+ep` on `/usr/sbin/nginx`) |
| Volumes | None required (mount `/tmp/nginx` as tmpfs when using `read_only: true`) |
| `TZ` | `Etc/UTC` |

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD ["/usr/local/bin/excalidraw-healthcheck"]
```

Probes `http://127.0.0.1:80/healthz` and verifies HTTP `200` with body `OK`. Tested on `amd64` and `arm64`; do not disable in Compose.

## Upgrade / Migration from `excalidraw/excalidraw`

Drop-in replacement on port `80/tcp`: swap the image to `dgcosenza/excalidraw@sha256:<digest>` (optionally adding `read_only: true` + `tmpfs: [/tmp/nginx:uid=1000,gid=1000]`).

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/excalidraw-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/excalidraw:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/excalidraw:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/excalidraw:latest)

gh attestation verify oci://ghcr.io/dgcosenza/excalidraw:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Zero runtime Node.js:** Only compiled static assets and hardened `nginx-light` enter the final image.
- **Rootless & read-only rootfs ready:** Runs as UID/GID `1000:1000` with `server_tokens off`, `nosniff`, `SAMEORIGIN`, and `Permissions-Policy`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/excalidraw-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/excalidraw:local .
./tests/smoke.sh dgcosenza/excalidraw:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/excalidraw-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:33 UTC** with `--no-cache`: resolves latest `excalidraw/excalidraw` release and `debian:13.8-slim` digest; rebuilds the SPA and runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`; publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry; syncs docs & Hub overview; and manages a single `ci-failure` issue.

## Design Decisions

- **Static NGINX runtime on Debian 13:** Eliminates Node/npm runtime CVEs and shrinks the runtime image.
- **Non-root port 80 via `cap_net_bind_service`:** Preserves drop-in port `80` parity with upstream `excalidraw/excalidraw` without running NGINX as root.

## License

- **Packaging, configs, workflows, and documentation (`packaging: MIT`):** [MIT License](https://github.com/dgcosenza/excalidraw-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream `excalidraw/excalidraw` (`upstream: MIT`):** [MIT License](https://github.com/excalidraw/excalidraw/blob/master/LICENSE). See [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/excalidraw-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream: [Excalidraw](https://github.com/excalidraw/excalidraw).
