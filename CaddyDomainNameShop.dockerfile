FROM caddy:2.11.2-builder-alpine AS builder

RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    xcaddy build \
    --with github.com/caddy-dns/domainnameshop \
    --with github.com/mholt/caddy-l4/modules/l4proxy@v0.1.0

FROM caddy:2.11.2

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
