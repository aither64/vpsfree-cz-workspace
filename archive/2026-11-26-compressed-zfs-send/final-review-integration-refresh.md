# Default-target refresh review

Reviewer0 completed the affected-lane final review on 2026-11-27 with **no
findings**. The retained reviewer used Daybreak Blue at xhigh effort with
read-only access. The overall risk remains high because the unchanged feature
affects host ZFS transfers; the selected lanes were general,
architecture/repetition, and risk/compatibility. The earlier full reviews remain
authoritative for byte-identical feature content.

## vpsAdminOS

- Prior reviewed/exercised range:
  `ff3450aad138e00d3be0e8a6b875b396d54d9e66..ca3b829d5c253b68c8eae15f549fe3b6a51ae684`.
- Refreshed range:
  `3e12206ba49afd839ecdffce4d20219ed1fd8d6e..39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39`.
- Commits: policy `5250c7eb8239e845f476fe5300c21fdb7857bcdf`,
  regression `39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39`.

The policy patch is unchanged. The only overlap is `tests/all-tests.nix`: the
target's `zfs/ugidmap` removal and generic-livepatch composition remain, while
the feature still adds exactly one `zfs/send-recv` registration after
`zfs/overlayfs-deadlock`. All 14 other feature paths and all 60 non-overlap
target path deltas are byte-identical. Registration, real DSL discovery,
formatting, hooks, and whitespace checks pass. The final history is two coherent
commits with no migrations, schema changes, repeated dependency/generated
streams, or obsolete approaches.

## vpsAdmin

- Prior reviewed/exercised range:
  `99207a8dcd92f5907c52dbc99af52b30aa7ecac1..12f02d1f0b9d941212b8282ad10684cb842fbcc0`.
- Refreshed range:
  `991c455b1d515886642e680939fc2a5db8d39e87..6c45b87ab4f1934f90f0575f58e1149e72c8f0b6`.
- Commits: policy `6225e41f0a4ec20575aec3a6fc239b322d00ccf0`,
  payload tests `a000b85c1c3ba3b4fe38abfdd90de0c442222b9a`,
  locale isolation `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6`.

The latter two patch IDs are unchanged. The sole policy overlap preserves the
target's runtime-mode configuration and the feature's atomic candidate load,
strict compression boolean, rejected-reload behavior, and callback suppression.
The target runtime-mode examples and feature policy examples remain unchanged,
separated only by the lint-required blank line. All 13 non-overlap feature paths
and all 18 non-overlap target deltas are byte-identical. The combined config
suite passes 20/20, and syntax, RuboCop, mandatory hooks, and whitespace checks
pass. The final history is three coherent commits with no migrations, schema
changes, repeated dependency/generated streams, or obsolete approaches.

## Decision and residual limits

Both refreshed candidates may be published and integrated fast-forward-only
into their authorized defaults after fresh remote-target equality checks and
required merge hooks inside short repository claims. Prior VM and CI receipts
remain evidence for their actual historical heads and are reusable because the
behavior-bearing feature blobs are unchanged; they must not be relabeled as
exact refreshed-head executions. Per the user's decision, the unrelated target
refresh does not require another full vpsAdmin CI run. Fleet receiver and pool
compatibility remains a rollout gate. This review authorizes no configuration
integration, deployment, activation, default rewrite, or lifecycle action.
