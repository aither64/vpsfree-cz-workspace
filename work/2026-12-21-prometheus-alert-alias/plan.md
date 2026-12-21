# Restore aliases on node-down alerts

## Goal

Make both `NodeDownCritical` and `NodeDownFatal` match a silence such as
`alias="node1.stg"` for `node1.stg.vpsfree.cz`.

## Scope and compatibility

Change the node-down rules in `vpsfree-cz-configuration`. Preserve the existing
node-level reachability checks, timing, alert labels other than the addition of
`alias`, and severity. Adding a label changes the identity of active alerts;
coordinate any production rollout separately. No persistent data migration or
other repository is anticipated. No merge or deployment in this work.

## Approach and verification

Trace where the canonical alias is available and why node-level evaluation removes
it. Have the architect confirm the data source and the implementer change both
rules. Use rendered-rule and Prometheus checks to confirm both aliases and
verify multi-interface failure behavior, then run independent review and
applicable monitor configuration checks. Keep implementation details and
verification evidence here; no maintained end-user docs expected.
