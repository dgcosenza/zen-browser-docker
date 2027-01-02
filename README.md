# Zen Browser - Hardened Debian 13 (trixie-slim) Container Image

[![Daily CI](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/zen-browser-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/zen-browser-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17239/badge)](https://www.bestpractices.dev/projects/17239)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fzen-browser%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fzen-browser%2Fsupply-chain.json)](https://github.com/dgcosenza/zen-browser-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fzen-browser%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/zen-browser-docker?label=version&logo=github)](https://github.com/dgcosenza/zen-browser-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/zen-browser-docker?label=released&logo=github)](https://github.com/dgcosenza/zen-browser-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/zen-browser-docker?logo=github)](https://github.com/dgcosenza/zen-browser-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/zen-browser?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/zen-browser)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/zen-browser/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/zen-browser)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker/pkgs/container/zen-browser)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/zen-browser-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MPL--2.0-green?logo=opensourceinitiative&logoColor=white)](https://github.com/zen-browser/desktop/blob/dev/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/zen-browser-docker?logo=github)](https://github.com/dgcosenza/zen-browser-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Web Desktops, Remote & VMs):** Isolated Firefox-based Zen Browser desktop running inside a container and accessible from any web browser over noVNC for sandboxed or remote browsing.

A hardened multi-arch **Zen Browser** browser-accessible Web Desktop container built on **Debian 13 (`trixie-slim`)** with TigerVNC, Openbox, SHA-256-verified static noVNC `1.7.0`, and NGINX HTTP/HTTPS reverse proxy. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/zen-browser`](https://hub.docker.com/r/dgcosenza/zen-browser)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/zen-browser`](https://github.com/dgcosenza/zen-browser-docker/pkgs/container/zen-browser) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/zen-browser`](https://gitlab.com/dgcosenza/containers/container_registry/13089929) (identical signed digest)
- **Source Repository:** [`dgcosenza/zen-browser-docker`](https://github.com/dgcosenza/zen-browser-docker)

## Overview

`dgcosenza/zen-browser` packages official multi-arch **Zen Browser** Linux releases (`zen.linux-x86_64.tar.xz` and `zen.linux-aarch64.tar.xz` from `zen-browser/desktop`) on **Debian 13 (`trixie-slim`)** with TigerVNC, Openbox, static noVNC `1.7.0`, and NGINX (`:3000` HTTP / `:3001` HTTPS).

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Zen Browser | `1.28b` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 403.1 MB, arm64: 1085.2 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/zen-browser@sha256:9008034e254a4b433144ae8f820f1b5a12658b939814635fc849ed6e1dc051bc` |
| GHCR mirror | `ghcr.io/dgcosenza/zen-browser@sha256:9008034e254a4b433144ae8f820f1b5a12658b939814635fc849ed6e1dc051bc` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/zen-browser@sha256:9008034e254a4b433144ae8f820f1b5a12658b939814635fc849ed6e1dc051bc` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (54 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/zen-browser`), **GHCR** (`ghcr.io/dgcosenza/zen-browser`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/zen-browser`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `1.24.3b`) | Moving | Latest verified build for that upstream release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

Pin production deployments by immutable digest: `dgcosenza/zen-browser@sha256:<digest>` or `ghcr.io/dgcosenza/zen-browser@sha256:<digest>`.

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` before `docker compose up -d`.

```bash
docker run -d --name zen-browser --restart unless-stopped \
  --security-opt no-new-privileges:true --shm-size 1g \
  -p 127.0.0.1:3000:3000 -p 127.0.0.1:3001:3001 \
  -e PUID=1000 -e PGID=1000 -e TZ=Etc/UTC \
  -v zen_browser_config:/config \
  dgcosenza/zen-browser:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/zen-browser-docker/blob/main/docker-compose.example.yml):

```yaml
services:
  zen-browser:
    image: dgcosenza/zen-browser:latest
    container_name: zen-browser
    restart: unless-stopped
    shm_size: "1gb"
    security_opt:
      - no-new-privileges:true
    ports:
      - "127.0.0.1:3000:3000"
      - "127.0.0.1:3001:3001"
    environment:
      PUID: "1000"
      PGID: "1000"
      TZ: "Etc/UTC"
      TITLE: "Zen Browser"
      CUSTOM_USER: "admin"
      PASSWORD_FILE: "/run/secrets/zen_browser_password"
    secrets:
      - zen_browser_password
    volumes:
      - zen_browser_config:/config
secrets:
  zen_browser_password:
    file: ./secrets/zen_browser_password.txt
volumes:
  zen_browser_config:
```

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `PUID` / `PGID` | `1000` / `1000` | UID and GID mapped to the desktop user `abc`. |
| `CUSTOM_USER` | `abc` | Username when HTTP Basic Authentication is enabled. |
| `PASSWORD` / `PASSWORD_FILE` | *(empty)* | Optional password or Docker secret path enabling HTTP Basic Auth on `:3000` / `:3001`. |
| `SCREEN_WIDTH` / `SCREEN_HEIGHT` | `1440` / `900` | Initial virtual display geometry (`AcceptSetDesktopSize=1` resizes dynamically). |
| `TITLE` | `Zen Browser` | Browser tab title in the noVNC web client. |
| `TZ` | `Etc/UTC` | Container timezone. |

**Ports:** `3000/tcp` (HTTP noVNC), `3001/tcp` (HTTPS noVNC). **Volumes:** `/config`. **User:** `abc` (`PUID:PGID`, default `1000:1000` via `setpriv`). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD ["sh", "-c", "curl -sk -o /dev/null -w '%{http_code}' --max-time 5 https://127.0.0.1:3001/ | grep -qE '^(200|301|302|401)$'"]
```

Probes `https://127.0.0.1:3001/` and verifies TLS + NGINX + noVNC readiness (`200` or `401` when Basic Auth is active).

## Web Desktop Architecture & Authentication

1. Connect over HTTPS at `https://127.0.0.1:3001/` (or place behind a TLS reverse proxy on `:3000`).
2. Provide `PASSWORD_FILE=/run/secrets/...` to enforce bcrypt HTTP Basic Authentication via NGINX.

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/zen-browser-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/zen-browser:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/zen-browser:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/zen-browser:latest)

gh attestation verify oci://ghcr.io/dgcosenza/zen-browser:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated in CI by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Hardened runtime:** Runs under `tini` PID 1 with least-privilege capabilities and `no-new-privileges:true`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/zen-browser-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/zen-browser:local .
./tests/smoke.sh dgcosenza/zen-browser:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/zen-browser-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:44 UTC** with `--no-cache`: refreshes the `debian:13.8-slim` digest and OS security patches, runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`, publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry, creates a signed GitHub Release, syncs docs & Docker Hub overview, and manages a single `ci-failure` issue.

## Design Decisions

- **Native `x86_64` and `aarch64` official upstream tarballs:** Runs native Zen Browser builds on both `linux/amd64` and `linux/arm64`.
- **Non-root desktop session:** Drops privileges via `setpriv` to `abc` (`1000:1000`).

## License

Packaging, scripts, workflows, and documentation (`packaging: MIT`, `upstream: MPL-2.0`) are licensed under the [MIT License](https://github.com/dgcosenza/zen-browser-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**. Third-party upstream notices: [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/zen-browser-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream project: [zen-browser/desktop](https://github.com/zen-browser/desktop/blob/dev/LICENSE).
