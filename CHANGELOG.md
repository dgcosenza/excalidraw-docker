# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [0.18.1] — 2026-11-28

### Automated Daily Build
- Verified components: Excalidraw `0.18.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (15 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/excalidraw@sha256:2a748ef6fa3cc043f9a750d4d1fb9dbc472fbf88fdd2739ba9c94f17f6e54e50` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [0.18.1] — 2026-11-27

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) + NGINX Excalidraw `0.18.1` image with rootless execution, read-only rootfs compatibility, CI-verified `/healthz` healthcheck, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
