# syntax=docker/dockerfile:1

ARG BUILDER_IMAGE=caddy:2-builder-alpine
ARG RUNTIME_IMAGE=caddy:2-alpine

# ==============================
# Build Stage
# ==============================
FROM ${BUILDER_IMAGE} AS builder

ARG CADDY_VERSION
ARG CF_VERSION
ARG TC_VERSION
ARG ALI_VERSION

# Validate required build arguments
RUN set -eu; \
    : "${CADDY_VERSION:?CADDY_VERSION is required}"; \
    : "${CF_VERSION:?CF_VERSION is required}"; \
    : "${TC_VERSION:?TC_VERSION is required}"; \
    : "${ALI_VERSION:?ALI_VERSION is required}"

# Build Caddy with DNS providers
RUN xcaddy build "${CADDY_VERSION}" \
    --with "github.com/caddy-dns/cloudflare@${CF_VERSION}" \
    --with "github.com/caddy-dns/tencentcloud@${TC_VERSION}" \
    --with "github.com/caddy-dns/alidns@${ALI_VERSION}"

# ==============================
# Runtime Stage
# ==============================
FROM ${RUNTIME_IMAGE}

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

LABEL org.opencontainers.image.title="Caddy DNS"
LABEL org.opencontainers.image.description="Caddy with Cloudflare, TencentCloud and AliDNS"
