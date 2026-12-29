#!/bin/sh

# The gate in front of Grist and Authentik are reached on the proxy network
# under their swarm service names: the stack name (the app's domain with dots
# turned into underscores) followed by the service name, "gate" and "app".
# GRIST_URL and SCIM_URL in the environment override this. Authentik answers 404 to such a service
# name, so the SCIM requests carry its domain as Host (SCIM_HOST).

set -e

stack_name() {
    printf '%s' "$1" | tr '.' '_'
}

GRIST_URL="${GRIST_URL:-http://$(stack_name "${GRIST_DOMAIN}")_gate:8484}"
SCIM_URL="${SCIM_URL:-http://$(stack_name "${AUTHENTIK_DOMAIN}")_app:9000/source/scim/${SCIM_SOURCE:-masterdata}/v2}"
SCIM_HOST="${SCIM_HOST:-${AUTHENTIK_DOMAIN}}"
export GRIST_URL SCIM_URL SCIM_HOST

exec authentik-sync "$@"
