# Documentation placement review

| Original material | Current authoritative home |
| --- | --- |
| Campaign behavior, membership, atomicity, transaction rollback, retry, member privacy, WebUI | vpsAdmin docs/ip-release.md |
| Reservation participation, charge provenance, teardown evidence, populated-network invariants, async disownership and completion metadata | vpsAdmin docs/ip-locking.md |
| Repeatable accounting/resource-type audit, missing-environment SQL, reconciliation, pending-chain recovery | vpsAdmin docs/ip-ownership-operations.md |
| Supported schema/writer transition, older-chain drain, registration/network freeze, API/UI/discovery and registry ordering, software rollback | vpsAdmin docs/upgrade-ip-ownership-reservations.md |
| Unmerged/intermediate schemas, disposable resets, concrete vpsFree.cz overlay installation/removal and this review update | rollout-notes.md and existing state/review-guide records |

The guide scopes the upgrade to the existing multi-location charge column plus
legacy writers and the coordinated writers/campaign migration20260909170000.
The new migration does not establish charge provenance or repair historical
resource types. No release number or support for intermediate feature schemas
is implied. Feature behavior remains readable without session records.

Checked retention of writer coordination; old IP/host/DNS/export/quota chain
draining; network-semantic and registration restrictions through forward and
rollback transitions; no current-location inference; resource-type audit even
with non-null provenance; owner/quota retention on failure; pending-chain and
combined confirmation recovery; retained additive history; notification registry
ordering; API before WebUI and discovery refresh; and inability to recover
redistributed addresses by reverting code. Markdown link checks passed28 links.

The filter description is deliberately purpose compatibility, not availability
for allocation. The existing literal purpose contract is preserved, with
usable_for intersecting it. Networking and DNS retain existing visibility and
other filters. No production rollout or documentation-only deployment occurs.
