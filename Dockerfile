# renovate: datasource=docker depName=ghcr.io/apollographql/apollo-runtime extractVersion=^[^_]+
FROM ghcr.io/apollographql/apollo-runtime:0.0.120_router2.19.2_mcp-server2.4.0@sha256:71906f66fe1ab38452f54f6f06b3cef2ec4b697b2c109f6519eca96521f12df9

# Replaces the runtime container's built-in router config with this repo's router.yaml.
COPY router.yaml /config/router_config.yaml

# For local development without GraphOS:
# Uncomment the line below to use a locally composed supergraph schema
# COPY data/schema.graphql /config/schema.graphql

ENTRYPOINT ["/init"]
