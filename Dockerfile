# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG ZEN_VERSION=1.24.3b
ARG NOVNC_VERSION=1.7.0
ARG NOVNC_SHA256=b1003a11b6e6e8d8f7f5e5586daae7f8ca651d8aee0aa155ff9ac841c48f52c6

FROM ${DEBIAN_BASE} AS runtime
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG ZEN_VERSION
ARG NOVNC_VERSION
ARG NOVNC_SHA256


ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/zen-browser-docker"
ARG DEBIAN_FRONTEND=noninteractive

LABEL org.opencontainers.image.title="Zen Browser Web Desktop (Debian 13)" \
      org.opencontainers.image.description="Hardened multi-arch Debian 13 (trixie-slim) web-accessible Zen Browser desktop using TigerVNC, noVNC, and HTTPS NGINX proxy, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/zen-browser" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${ZEN_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="MPL-2.0 AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.zen_browser.upstream_version="${ZEN_VERSION}"

RUN set -eux; \
    apt-get update; \
    apt-get -y upgrade; \
    apt-get install -y --no-install-recommends \
      apache2-utils ca-certificates curl dbus-x11 fonts-noto-color-emoji \
      fonts-noto-core libegl1 libgl1-mesa-dri mesa-va-drivers \
      nginx-light openbox openssl passwd procps tigervnc-standalone-server \
      tini tzdata util-linux websockify xclip xdg-utils; \
    curl -fsSLo /tmp/novnc.tar.gz \
      "https://github.com/novnc/noVNC/archive/refs/tags/v${NOVNC_VERSION}.tar.gz"; \
    echo "${NOVNC_SHA256}  /tmp/novnc.tar.gz" | sha256sum -c -; \
    mkdir -p /tmp/novnc-src /usr/share/novnc; \
    tar -xzf /tmp/novnc.tar.gz --strip-components=1 -C /tmp/novnc-src; \
    cp -a /tmp/novnc-src/app /tmp/novnc-src/core /tmp/novnc-src/vendor \
      /tmp/novnc-src/vnc.html /tmp/novnc-src/vnc_lite.html /tmp/novnc-src/LICENSE.txt \
      /usr/share/novnc/; \
    rm -rf /tmp/novnc.tar.gz /tmp/novnc-src; \
    apt-get install -y --no-install-recommends \
      libasound2t64 libatk1.0-0t64 libatk-bridge2.0-0t64 libcups2t64 libdrm2 \
      libgbm1 libgtk-3-0t64 libnspr4 libnss3 libxcomposite1 libxdamage1 \
      libxfixes3 libxkbcommon0 libxrandr2 xz-utils; \
    case "${TARGETARCH}" in \
      amd64) ZEN_ASSET="zen.linux-x86_64.tar.xz" ;; \
      arm64) ZEN_ASSET="zen.linux-aarch64.tar.xz" ;; \
      *) echo "Unsupported TARGETARCH: ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    curl -fsSLo /tmp/zen.tar.xz "https://github.com/zen-browser/desktop/releases/download/${ZEN_VERSION}/${ZEN_ASSET}"; \
    mkdir -p /opt/zen; \
    tar -xJf /tmp/zen.tar.xz --strip-components=1 -C /opt/zen; \
    rm -f /tmp/zen.tar.xz; \
    ln -sf /opt/zen/zen /usr/local/bin/zen; \
    groupadd --gid 1000 abc; \
    useradd --uid 1000 --gid 1000 --create-home --home-dir /config \
      --shell /bin/bash --comment 'Zen Browser desktop user' abc; \
    mkdir -p /defaults /config  /run/firefox-web /var/log/nginx /var/lib/nginx; \
    chown -R abc:abc /config  /run/firefox-web /var/log/nginx /var/lib/nginx; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

COPY defaults/ /defaults/
COPY --chmod=0755 scripts/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

ENV PUID=1000 \
    PGID=1000 \
    TZ=Etc/UTC \
    HOME=/config \
    DISPLAY=:1 \
    TITLE="Zen Browser" \
    SCREEN_WIDTH=1440 \
    SCREEN_HEIGHT=900 \
    SCREEN_DEPTH=24 \
    PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games"

EXPOSE 3000 3001
VOLUME ["/config"]

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD ["sh", "-c", "curl -sk -o /dev/null -w '%{http_code}' --max-time 5 https://127.0.0.1:3001/ | grep -qE '^(200|301|302|401)$'"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]
