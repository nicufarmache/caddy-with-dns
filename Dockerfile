ARG CADDY_BUILDER_IMAGE=caddy:builder
ARG CADDY_IMAGE=caddy:latest

FROM ${CADDY_BUILDER_IMAGE} AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/route53@v1.6.3 \
    --with github.com/caddy-dns/cloudflare@v0.2.4

FROM ${CADDY_IMAGE}

COPY --from=builder /usr/bin/caddy /usr/bin/caddy