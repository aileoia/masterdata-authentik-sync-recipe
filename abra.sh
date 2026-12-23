# Set any config versions here
# Docs: https://docs.coopcloud.tech/maintainers/handbook/#manage-configs
export ENTRYPOINT_VERSION=v2

# Reconcile once now and print the changes; add --dry-run to only print them.
#   abra app cmd <domain> app sync_once [--dry-run]
sync_once() {
    /abra-entrypoint.sh run-once "$@"
}

# Print the running service's last runs.
#   abra app cmd <domain> app sync_health
sync_health() {
    /abra-entrypoint.sh health
}
