# Final naming provider-routing review

**No findings** in the general, architecture/repetition, scope/proportionality
or risk/compatibility lanes. The committed naming fix may proceed to its planned
native and packaged verification. Earlier review findings remain resolved.

Reviewer: `/root/optional_questions_review`, retaining independent
`gpt-6-astra` / `xhigh` settings. Risk classification: High, owing to provider
routing, the cross-project native protocol boundary and ordered deployment.
This review follows the mandatory-change-review skill and all four lane
references, with applicable workspace and repository guidance.

## Reviewed scope and exact heads

I inspected the complete final diffs and commit series, the new provider
implementation and tests, adjacent lifecycle RPC validation, provider
catalog/state readers, preparation execution, naming-child ownership and
documentation. I independently checked actual heads, merge bases, clean project
worktrees and semantic dependency identities.

| Repository | Feature base | Final head |
| --- | --- | --- |
| codex-web | `c064ce09cfcea8d8af6bf676635a53cd823f772c` | `f3633de3903fc85ca829fbb641b44b016ba152be` |
| dev-workspace | `ea3f9d36397e8c2c846bd456e51385d73a3a358a` | `4df105202d8858bffdc835c4b14d528494f8f1dd` |
| workspace | `d727c85a0f97d2739a1dcd86321e54043f781936` | `7b3e8a4b2a2aa530500490b70305412367969fba` |
| vpsfree-cz-configuration | `e646cf61dff7557c16ee2534ae5b809efa6a2d94` | `c464fe0d34ac7ccc9e388c6be1e9dfcad21100f9` |

Packet diffs match the actual ranges. The workspace packet omits only the
last unchanged blank context line; the actual diff was also inspected.

The workspace's remote merge base remains `f9541343`. Its complete range
additionally includes 12 shared-master coordination commits preceding
`d727c85a`; their changes are confined to `archive/`, `work/` and two `notes/`
files. They add no project implementation or additional input-update stream.
The one initiative feature commit follows that shared baseline. Other recorded
feature bases match the current local origin/master references.

## Lane conclusions

- **General:** `runPreparation` forwards the provider from the accepted
  snapshot. The normal adapter reads the current catalog/state on each call,
  chooses the explicit provider or current active default, and rejects invalid
  routing before creating the client or sending the prompt. Generic portals
  retain native-default behavior only through the existing missing-catalog
  admission rule; a missing catalog cannot conceal existing provider state.
  Tests cover accepted-provider forwarding, changed defaults, explicit
  overrides, unavailable selections and unconfigured compatibility.
- **Architecture:** codex-web owns the additive `ModelProvider` option and its
  native transport. The existing lifecycle RPC boundary validates the response
  provider even for the helper's private client, so no duplicate echo validator
  was introduced. The runtime owns workspace selection through its existing
  provider catalog/state reader. Its internal Config injection and callers
  were updated consistently. Source searches identify the runtime naming
  adapter as the production `RunEphemeralTurn` consumer in these projects;
  generic helper callers may continue to omit the option.
- **Scope:** The change addresses the demonstrated difference between the
  accepted/workspace provider and the naming child's global default. It adds
  no provider-switch framework, fallback provider, credential modification or
  change to existing conversations. Fixed Luna/low settings, naming policy,
  no-tool restrictions, scratch isolation, deadlines and concurrency limits
  remain with their existing owners.
- **Risk and compatibility:** Explicit provider selection is sent on
  `thread/start`; the existing lifecycle validation requires an exact
  `modelProvider` echo before `turn/start`. Missing or different echoes return
  the static helper error without sending the naming input for inference.
  Remote diagnostics do not escape the naming error boundary. The optional
  field uses the existing pinned native protocol; Codex remains 0.163.0.
  Preparation schema, digests, identities and retry behavior are unchanged.
  Older runtimes can still read saved requests but retain the routing defect.
  Current provider defaults are resolved per call, while connection/authentication
  configuration changes retain the documented naming-child restart requirement.

The helper and runtime documentation describe the provider selection, refusal,
native-default and restart semantics in their owning projects. Individual
deployment evidence remains separate in the initiative records.

## Complete history, consolidation and migrations

The helper range has two independent logical commits: optional-question support
`641907fb`, then utility provider routing `f3633de3`. The runtime range has
question integration `0aef1e24`, archive repair `eeff83f9`, and naming routing
`4df10520`. The final implementation, tests and documentation align with those
purposes.

An independent range-diff against the previously reviewed runtime
`1395387f` confirms that the archive repair is patch-identical. The earlier UI
commit changes only its dependency, module and vendor selections to the final
helper revision. The new naming behavior remains in its separate logical
commit. No obsolete implementation, superseded fixup or branch-only
compatibility path remains.

The runtime's codex-web input/module/vendor stream appears once, in
`0aef1e24`. Workspace and configuration each have one final runtime pin update.
Their runtime revision and narHash agree at `4df10520`; all helper locks select
`f3633de3`, matching Go pseudo-version
`v0.0.0-20261020104517-f3633de3903f`. The workspace extension remains
`767dfd587e346168e1443e65ccdb67ce748f3fe3`. Configuration's generated changelog
retains the actual `6ab3b48f` baseline and complete useful runtime history.

Previously deployed source identities remain reachable through local and
origin-tracking `-deployed-1395387f`, `-deployed-0383f0bc` and
`-deployed-316a071c` refs. Those preserve rollout provenance without retaining
redundant pin commits in the final feature series. No intermediate update
requires a separate commit in these final ranges.

**No migrations.** The complete feature ranges introduce no database, native
protocol schema, preparation-record, archive-journal or cleanup-sidecar
migration. There is no merged, released, deployed or externally consumed
migration lineage to preserve.

## Verification limits and next step

The packet reports passing focused helper provider/echo tests and runtime
naming, provider-selection, forwarding and lifetime tests. I inspected these
tests and the new native regression; I did not run them. The native regression
uses a private home and distinct synthetic default/selected providers, checks
the fixed model and empty tools, and asserts no inference reaches the wrong
provider. It is environment-gated and still needs the explicitly planned run
against the pinned native binary; ordinary helper checks alone can skip it.

Full packaged verification and synthetic acceptance through the deployed naming
path remain outstanding. No private accepted prompt, credential or preparation
record was read. No source edit, test, nested agent, session/worktree mutation,
merge or deployment was performed; only this report was written.

Next: execute the planned native and package checks, then continue the authorized
ordered deployment and acceptance. This report establishes the reviewed final
series; it does not claim those later checks or deployment have passed.
