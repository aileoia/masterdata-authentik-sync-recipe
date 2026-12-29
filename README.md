# masterdata-authentik-sync

> One-way provisioning of association master data from Grist into
> Authentik over SCIM.

<!-- metadata -->

- **Category**: Utilities
- **Status**: 1, alpha
- **Image**: [`ghcr.io/aileoia/masterdata-authentik-sync`](https://github.com/aileoia/masterdata-authentik-sync/pkgs/container/masterdata-authentik-sync), 4, upstream
- **Healthcheck**: Yes
- **Backups**: No
- **Email**: N/A
- **Tests**: No
- **SSO**: N/A

<!-- endmetadata -->

The service reads persons and groups from Grist and writes users and groups
to an Authentik SCIM source. It runs once at start, every `SYNC_INTERVAL`
seconds, and shortly after a Grist webhook calls
`POST http://<stack name>_app:8000/trigger` over the proxy network. It has no
public route and keeps no data.

Grist is reached through the gate in front of it, a service named `gate` that
listens on port 8484 in Grist's stack, never directly.

## Before deploying

- Authentik has a SCIM source with the slug `SCIM_SOURCE` whose token is the
  value of this app's secret `scim_token`.
- Grist has a service account that may only read the master data; its API key
  is this app's secret `grist_api_key`. Only Grist can make the key.
- Both apps are deployed on the same server, on the `proxy` network.

## Quick start

```sh
abra app new github.com/aileoia/masterdata-authentik-sync-recipe
abra app config <domain>     # GRIST_DOMAIN, AUTHENTIK_DOMAIN
abra app secret insert <domain> scim_token v1 <the SCIM source's token>
abra app secret insert <domain> grist_api_key v1 <the service account's API key>
abra app deploy <domain>
abra app cmd <domain> app sync_once --dry-run
```

## Commands

- `abra app cmd <domain> app sync_once [--dry-run]`: reconcile once and
  print the changes.
- `abra app cmd <domain> app sync_health`: print the last runs of the
  running service.

Code and tests: [`aileoia/masterdata-authentik-sync`](https://github.com/aileoia/masterdata-authentik-sync).
