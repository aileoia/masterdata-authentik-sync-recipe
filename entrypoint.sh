#!/bin/sh

# Directus and Authentik are reached on the proxy network under their swarm
# service names: the stack name (the app's domain with dots turned into
# underscores) followed by the service name "app". DIRECTUS_URL and SCIM_URL
# in the env file override this.

set -e

stack_name() {
    printf '%s' "$1" | tr '.' '_'
}

DIRECTUS_URL="${DIRECTUS_URL:-http://$(stack_name "${DIRECTUS_DOMAIN}")_app:8055}"
SCIM_URL="${SCIM_URL:-http://$(stack_name "${AUTHENTIK_DOMAIN}")_app:9000/source/scim/${SCIM_SOURCE:-masterdata}/v2}"
export DIRECTUS_URL SCIM_URL

exec authentik-sync "$@"
