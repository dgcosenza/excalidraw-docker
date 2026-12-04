# syntax=docker/dockerfile:1.7

ARG NODE_BASE=node:22-trixie-slim@sha256:f0960f8dc047f358e3fb428f36ccba21732194fa5f0cac849f401e63e62fb9e6
ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG EXCALIDRAW_VERSION=0.18.1

# ---- Stage 1: build static Excalidraw SPA from official upstream release ----
FROM --platform=$BUILDPLATFORM ${NODE_BASE} AS builder

ARG EXCALIDRAW_VERSION
ARG DEBIAN_FRONTEND=noninteractive
WORKDIR /opt/excalidraw

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates git \
    && rm -rf /var/lib/apt/lists/* \
    && git clone --depth 1 --branch "v${EXCALIDRAW_VERSION}" https://github.com/excalidraw/excalidraw.git . \
    && yarn --frozen-lockfile --ignore-engines --network-timeout 600000 \
    && NODE_ENV=production yarn --ignore-engines build:app:docker

# ---- Stage 2: hardened, non-root Debian 13 + NGINX static runtime (zero Node.js) ----
FROM ${DEBIAN_BASE} AS runtime-root

ARG EXCALIDRAW_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/excalidraw-docker"
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get -y upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        libcap2-bin \
        nginx-light \
        tini \
        tzdata \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /var/www/html/* /etc/nginx/sites-enabled/* \
    && groupadd --gid 1000 excalidraw \
    && useradd --uid 1000 --gid 1000 --home-dir /nonexistent --shell /usr/sbin/nologin excalidraw \
    && setcap cap_net_bind_service=+ep /usr/sbin/nginx \
    && mkdir -p /usr/share/nginx/html /tmp/nginx \
    && chown -R 1000:1000 /tmp/nginx /var/log/nginx

COPY --from=builder /opt/excalidraw/excalidraw-app/build /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/excalidraw-healthcheck

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG EXCALIDRAW_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/excalidraw-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

ENV TZ=Etc/UTC
EXPOSE 80

USER 1000:1000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["/usr/local/bin/excalidraw-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["nginx", "-g", "daemon off;"]

LABEL org.opencontainers.image.title="Excalidraw (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Excalidraw whiteboard image built from official source on Debian 13 (trixie-slim) + NGINX, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/excalidraw" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${EXCALIDRAW_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.excalidraw.upstream_version="${EXCALIDRAW_VERSION}"
