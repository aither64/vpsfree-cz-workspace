# 2026-12-15-pool-space-expansion-guard

## Goal

vpsadmin has a dataset auto-expansion feature. it works perfectly, but there's an edge case: if the whole zpool is running out of diskspace, it could auto-expand all datasets, even repeatedly, in order to givem them more space... but there might not be any space available. so this would just create noise, as it is sending emails to users, etc... when there's not enough space on the zpool, the auto-expand mechanism should not trigger. the monitoring system will notify the administrators, so all we have to do is to extend the auto-expansion mechanism to handle this scenario and do nothing when the pool is running out of space.

## Affected repositories

- `vpsadmin` owns the dataset auto-expansion decision and its side effects.

## Approach

Trace capacity reporting and the expansion entry point. Gate automatic
expansion on the backing pool's capacity before issuing expansion work or
sending mail. Normal scheduling should reconsider the dataset after space
becomes available.

## Decisions

- Existing monitoring owns administrator notification.
- The base already enforces configurable headroom within a managed filesystem.
  A nested managed filesystem can pass its threshold while the backing zpool
  falls below the same policy. Apply the existing policy at both levels and
  preserve normal expansion when both have room.

## Compatibility and deployment

Prefer an internal guard using existing data. Verify that older capacity
records, mixed-version deployments and a software rollback are supported.
Check for impact on schema, public API, node protocol and configuration.

## Documentation

Keep the rationale and capacity semantics with any existing maintainer
documentation for automatic expansion, or next to the guard if appropriate.

## Testing plan

Verify suppression on a constrained pool, including repeated evaluations and
absence of transaction and mail side effects. Verify normal expansion with
headroom and recovery once capacity returns. Run repository quick checks,
independent review and applicable existing CI.

The existing enforcement VM case uses synthetic usage. Isolate that value from
periodic reporting within this case and verify the actual stop and shrink
transactions. The [state](state.md) records component results, local VM checks
and hosted qualification separately.
