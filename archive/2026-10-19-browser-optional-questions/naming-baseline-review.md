# Naming deployment baseline refresh review

**No findings** in the affected general/history and risk/compatibility lanes at
configuration `e2013704a4e929f748fbeb69477b6730023ea0d4`. The refreshed source may
proceed to exact system preparation and supported job refresh. Activation and
live naming acceptance remain unverified.

Reviewer: retained independent thread
`01a158b3-36f1-79d1-ac68-59669f3edd1a`, with native turn context confirming
`gpt-6-astra` / `xhigh`. Risk remains High because this review covers host
deployment, generation identity, ordering and recovery. I read the mandatory
review skill and assigned lane references, applicable workspace guidance,
configuration instructions and aitherdev operations guide. The local operator
is trusted; remote clients remain untrusted. No roster change was made.

This report supplements [naming-startup-review.md](naming-startup-review.md)
and the directly verified fixture correction in
[naming-harness-correction.md](naming-harness-correction.md). Their unchanged
application conclusions remain retained. I inspected the actual
`c47e7b5..d68f88a` delta: it changes only the creation VM's `naming_proof`
helper in `nix/tests/session-creation.nix`, filtering complete request records
inside the guest and returning provider IDs. Production implementation,
documentation and package logic are unchanged by that correction.

The exact final ranges match
[naming-deployment-final-inventory.json](naming-deployment-final-inventory.json).
I independently checked the heads, clean project worktrees, merge bases,
complete commit lists and changed-file inventories:

| Repository | Base | Final head |
| --- | --- | --- |
| codex-web | `c064ce09cfcea8d8af6bf676635a53cd823f772c` | `f3633de3903fc85ca829fbb641b44b016ba152be` |
| dev-workspace | `ea3f9d36397e8c2c846bd456e51385d73a3a358a` | `d68f88aa6ffdf99e6929a29c0d9ad2531a19936a` |
| workspace | `d727c85a0f97d2739a1dcd86321e54043f781936` | `b0312c8775bba59f2c01585e259ba18845622f2a` |
| vpsfree-cz-configuration | `6e79db5ab5e3b4e35ba3db1c1c8b94c4b833abd2` | `e2013704a4e929f748fbeb69477b6730023ea0d4` |

The configuration feature series contains one generated commit,
`e2013704 inputs: set devWorkspace to d68f88aa`. The actual range-diff against
`e646cf61..c371e4d5` reports equality; both patches have stable patch ID
`54daee664d96260cf55a8ecb5fb4865ad466ad8a`. Supplied incoming and feature
diffs match Git exactly. The generated message preserves the actual
`6ab3b48f` predecessor and useful runtime changelog.

Whole-series conclusion: the helper retains two logical commits, optional
questions `641907fb` and utility provider selection `f3633de3`. Runtime retains
question integration `0aef1e24`, archive repair `eeff83f9`, and naming routing
`d68f88aa`, with the startup and fixture corrections folded into the naming
commit. The runtime's helper lock/module/vendor update is consolidated into
one update, and workspace and configuration each contain one final runtime
pin. No obsolete implementation iteration, fixup series, branch-only
compatibility path or redundant pin stream remains.

The prior deployed runtime `1395387f`, workspace `0383f0bc` and configuration
`316a071c` remain reachable through their exact local and origin-tracking
`-deployed-` refs. I verified those refs. They preserve the earlier deployed
boundary without retaining superseded pin commits in the final series.
The stopped naming rollout has introduced no additional deployed boundary.

**No migrations.** The complete feature inventory and retained application
review identify no database, native protocol, preparation-record,
archive-journal or cleanup-sidecar migration. This refresh changes no schema
or migration lineage; no intermediate migration needs preservation.

Incoming upstream commit `6e79db5a` changes only `flake.lock`, advancing
`vpsadminWebui` from `b9f47f06e0877eb4a160053c413c4b87dd4a3d55` to
`1092ea48d20e49e31fd3ef2fa82880f769d302d1`, with its timestamp and narHash.
No other lock node or input edge changes. Inspection of that repository's
merged range confirms frontend VPS resource summary, IP action layout and
advisory spacing changes, with supporting tests and documentation. It contains
no Nix packaging, BFF or dependency-input change. Its independent product
review is outside this assignment.

The effective target dependency is unchanged. Configuration `flake.nix:110`
maps the `vpsadmin-webui` channel to `vpsadminWebui`.
`cluster/cz.vpsfree/vpsadmin/int.vpsadmin-webui1/module.nix` selects that channel,
and its `config.nix` imports the WebUI module and packages. Aitherdev instead
selects `nixos-stable`, home-manager, llm-agents and dev-workspace in
`cluster/cz.vpsfree/machines/aitherdev/module.nix:7`; its host imports use those
roles. I traced the pinned confctl `7bee58a5`
`nix/flake/mk-confctl-outputs.nix`: it resolves roles from each machine's channels
and imports that machine's configuration. Shared module/input searches expose
no WebUI package consumption by aitherdev. All four selected aitherdev input
trees are recursively identical before and after this rebase and contain no
WebUI dependency.

Workspace and configuration select runtime `d68f88aa` with the same narHash
`sha256-y1WUDyssZu7a6LE9US+AFKeKdLHT1OTkQzFueZ4JSss=` and identical resolved
runtime inputs. Their helper selection matches `f3633de3` and the runtime's Go
module. Extension `767dfd587e346168e1443e65ccdb67ce748f3fe3`, the nested runtime
override, host/provider settings and Codex `0.163.0` contract are preserved.
The baseline introduces no new mixed-version or coordinated-node requirement.

This input equivalence does not certify the new system derivation. Confctl
embeds `self.rev` in configuration information, so the system must be prepared
and inspected from exact configuration `e2013704`. Existing application
verification remains bound to unchanged sources and inputs: the retained
runtime package report passed, CI `39415027233` passed fast/archive/creation
at `d68f88aa` with host conditionally skipped, and helper CI `39410168497`
passed at `f3633de3`. I inspected those records and verified the review and
verification evidence digests in both prepared snapshots.

The recorded system job `e0ecf4c6-809a-4161-8326-15652ec0f05a`, attempt
`dbb57477-a883-4ee2-8b27-ccdfbc3b5dd4`, is `needs_refresh` with
`baseline_changed`, phase `admitted`. The worker checks remote configuration
ancestry before `machine_intent` and adapter activation
(`libexec/workspace-coordination-execution.rb:956`). This refusal therefore
preceded machine mutation. Profile job `9204972c-3220-4c27-a570-02d5a48fdea5`
is recorded as unclaimed and waiting on that system job. Reservation
`90fb300f-69f5-41e4-a04a-7762125cd713` remains recorded under the same owner.

Remaining requirements before claiming deployment success:

- Prepare the exact new system source and include this review as checksummed
  evidence. Refresh the unclaimed system job through the supported coordinator
  using a new request ID and current job revision; preserve the old attempt,
  snapshot and explicit system-to-profile dependency.
- Reuse the prepared profile candidate only if authoritative checks still
  validate its artifact, source coverage, selected package generation,
  expected profile token and approval. This source review does not replace
  those live checks.
- Dry-activate under the held reservation, then perform the normal no-reboot
  system switch before profile selection. Verify final identities, services,
  Codex `0.163.0`, synthetic naming and conversation continuity.
- Retain forward application recovery and reconcile uncertain effects.
  Existing saved requests are not replayed by this review or rollout refresh.
  Keep the reservation through acceptance; integration, release, reboot and
  session closure still require their respective authorization.

The supported operations guide already covers these requirements, and the
unchanged naming contracts remain in runtime `docs/session-preparations.md`
and helper `docs/reference.md`. Individual refresh evidence belongs in this
initiative's rollout records. I performed read-only source/history/evidence
inspection and wrote only this report. No tests, builds, source edits,
deployment, private prompt inspection or nested agents were performed.
