# Metadata-only successor after affected review

Lead accepted the independent final review's sole Advisory: owning native
fixture commit described exact0.164 while the final recipe selects0.165.
This requested correction changes only that commit message. No source edits,
checks, native/VM commands, publication or lifecycle action ran.

Reviewed head `358c64ce22c8f3f3a65714604257a32cdf709c27` is retained by
`refs/heads/2026-10-28-workspace-deploy-speed-reviewed-moved-358c64ce`.
Final clean head is `fc7c6a05be304dccc86dd976a5d573e6ba72368c`;
base remains `cc0d452a0653a112c8a013492c1734d9554bb909` and tree remains
**`8e09834ce5812d62d8947f48ddf37ebba5857d31`**. Ordinary old/new diff is empty.
Every corresponding commit tree is identical. First five commit IDs are
unchanged; only native07dc→ab33 and descendant VM358c→fc7c hashes change.
Normal interactive edit/amend/rebase used runtime-git.lock, no-autostash and
no-update-refs, temporary commit body file, and ordinary hooks. No source
intervention, conflict, reset/clean/stash or hook bypass occurred.

Full final series:

```text
ab10f1f9beadd04df3b3bb91aefc4abcf8c19cd5 portal: cancel ordinary requests during shutdown
b6d4f21fd2c91292d99358a8dfcf0be58b0b4bee deps: select the rebased Codex maintenance client
efb3725fc29dbcf87781776c743246619513004b host: add package switch decision and timing diagnostics
c8ee5ca7337ffbce2034aac40637457f7a2d66a5 maintenance: retain active turns through workspace updates
70def0e6aae4f4f5ba48ff4208fe540655349750 portal: show workspace update progress and cancellation
ab33a9725870e9553abbc5a9052409ce07097340 test: cover native maintenance wait and drain
fc7c6a05be304dccc86dd976a5d573e6ba72368c test: add production workspace maintenance VM acceptance
```

Full reworded native owning commit body (`ab33a9725870e9553abbc5a9052409ce07097340`):

```text
test: cover native maintenance wait and drain

Define the maintenance acceptance recipe with synthetic model responses
against selected exact Codex 0.165.0, including model-selected CodeModeOnly
and strict operator policy refusal. Bind real pending tool identity to the
production maintenance verifier and controller, then check host-controlled
release, structured native drain, graceful exit and saved queue/goal
continuity. This recipe does not record native acceptance.

Keep all native state and sockets disposable. The fixture replaces the host
control subprocess and identity inventory, so it does not establish systemd
cutover or whole-profile recovery behavior.
```

[Before series/message/ref](moved-baseline-20261029/metadata-reword-before.json),
[final identity/full mapping](moved-baseline-20261029/metadata-reword-final.json),
[range-diff](moved-baseline-20261029/metadata-reword.range-diff), and
[ordinary operation log](moved-baseline-20261029/metadata-reword.log) retain the
metadata-only chain. Original reviewed358 source/evaluation/test/run receipts
are preserved unchanged. Historical0.164 source comments/failure records remain
unchanged, as do providerb193, all five pins, full input graph and migration
provenance. Existing source checks at358 retain their exact source applicability
because every source byte/input file is identical; no new execution or native
acceptance is inferred. Prior Nix evaluation receipts remain explicitly bound
to358; no new-head Nix evaluation or derivation/build reuse is claimed merely
from tree equality.

Lead will inspect this narrow requested message correction directly. No
reviewer rerun or source-check repeat is required by the assignment. Native0.165
source-permitted admission blocker, withdrawn deployment approval, unapproved
integration and all native/HUP/VM/runtime-publication holds remain unchanged.
Session remains open.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
