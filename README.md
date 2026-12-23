# masterdata-authentik-sync

> One-way provisioning of association master data from Directus into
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

The service reads persons and groups from Directus and writes users and
groups to an Authentik SCIM source. It runs once at start, every
`SYNC_INTERVAL` seconds, and shortly after Directus calls
`POST http://<stack name>_app:8000/trigger` over the proxy network. It has no
public route and keeps no data.

## Before deploying

- Authentik has a SCIM source with the slug `SCIM_SOURCE` whose token is the
  value of this app's secret `scim_token`.
- Directus has the user `DIRECTUS_EMAIL` with the password of this app's
  secret `directus_password`, and a policy that may read the master-data
  collections.
- Both apps are deployed on the same server, on the `proxy` network.

## Quick start

```sh
abra app new github.com/aileoia/masterdata-authentik-sync-recipe
abra app config <domain>     # DIRECTUS_DOMAIN, AUTHENTIK_DOMAIN, DIRECTUS_EMAIL
abra app secret insert <domain> scim_token v1 <the SCIM source's token>
abra app secret generate <domain> directus_password v1
abra app deploy <domain>
abra app cmd <domain> app sync_once --dry-run
```

## Commands

- `abra app cmd <domain> app sync_once [--dry-run]`: reconcile once and
  print the changes.
- `abra app cmd <domain> app sync_health`: print the last runs of the
  running service.

Code and tests: [`aileoia/masterdata-authentik-sync`](https://github.com/aileoia/masterdata-authentik-sync).
