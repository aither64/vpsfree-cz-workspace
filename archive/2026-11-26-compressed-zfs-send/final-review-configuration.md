# Configuration final review

Reviewer0 completed the final review of exact range
`3ddf5487d02398c90a5c2e462b380050ac24710e..9b0e2f2112520ec608baf0040f26a30ba7627f2d`
on 2026-11-27. The retained reviewer used Daybreak Blue at xhigh effort with
read-only access. Risk was classified high because the lock selects OS and
application graphs for staging and os-staging. General, scope/proportionality,
and risk/compatibility lanes were reviewed.

There were no Blocking or Important findings. One Advisory tracking finding was
resolved by removing stale pre-integration source-head text from `state.md`.

## Reviewed history and graph

1. `4e9b0c3b15224dd813e6df5527249d22806fb4c0` updates
   `vpsadminosOsStaging` and `vpsadminosStaging` to
   `39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39`.
2. `9b0e2f2112520ec608baf0040f26a30ba7627f2d` updates
   `vpsadminStaging` to
   `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6`.

The complete delta is `flake.lock`, 9 insertions and 9 deletions. Only
`locked.lastModified`, `locked.narHash`, and `locked.rev` change for those three
physical roots. All nodes, follows, root mappings, nixpkgs roots, production
roots, and separate service/WebUI application pins remain unchanged. The
service/WebUI graphs' existing follow of the staging OS root advances as intended
and is covered by the selected consumer build set.

The forced target rewrite from `75ce6e3c` to `3ddf5487` is fully reconciled:
the two bases have identical trees; the old unpublished and final candidate
heads have identical trees; both generated commits retain equal patch IDs and
range-diff entries. Superseded unpublished objects do not remain in final
history. The final series contains exactly two coherent logical update streams,
no obsolete/repeated channel streams, no migrations, and no schema, API,
protocol, log, or persisted-state changes.

The pinned revisions are the exact integrated remote defaults and both updates
are forward descendants of their prior pins. Generated hooks, graph assertions,
channel inventory, `check-update`, full configuration inventory, history,
whitespace, and clean-worktree checks pass.

## Decision

The selected builds may proceed in order:

1. the two `cz.vpsfree/nodes/stg/*` staging nodes;
2. on success, all 45 os-staging consumers across containers, vpsAdmin
   services, build machine, and the three named organization systems.

Lead disposition after review: the first build completed successfully for both
staging nodes. The user rejected the broad consumer batch as unrelated,
disproportionate verification; the lead agreed, stopped its exact process group,
and removed it from the integration gate. This narrows verification and does not
change the reviewed lock graph or source lineage.

Post-review outcome: the accepted gate was the successful focused two-node
staging build. The reviewed configuration was then published and integrated
fast-forward-only at `9b0e2f2112520ec608baf0040f26a30ba7627f2d` using the
normal fresh-target, hook, claim, SSH-push, and remote-proof process. No
deployment or activation was authorized or performed. If later rollback is
needed, generate a new forward `confctl inputs channel set --commit` change to
the recorded old pins; do not rewrite history or edit the lock manually.
