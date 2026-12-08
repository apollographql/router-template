# renovate: datasource=docker depName=ghcr.io/apollographql/apollo-runtime extractVersion=^[^_]+
FROM ghcr.io/apollographql/apollo-runtime:0.0.117_router2.19.2_mcp-server2.3.1

# Replaces the runtime container's built-in router config with this repo's router.yaml.
COPY router.yaml /config/router_config.yaml

# For local development without GraphOS:
# Uncomment the line below to use a locally composed supergraph schema
# COPY data/schema.graphql /config/schema.graphql

ENTRYPOINT ["/init"]
