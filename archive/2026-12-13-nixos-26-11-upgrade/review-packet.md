# Independent final review of the NixOS 26.11 configuration

## Scope and acceptance

The user requested porting the `vpsadminos-org-configuration` fleet from 26.05
to 26.11, updating confctl to master and vpsAdminOS to staging, and removing
martyet's SSH key from all systems covered by this configuration. After builds,
deploy through `builder.int.vpsadminos.org` using
`confctl deploy --reboot <machine> boot`, builder first with the other twelve
deployed serially. Merge to GitHub master only after verifying all services.

The affected repository is `vpsfreecz/vpsadminos-org-configuration`, in the
registered `worktrees/2026-12-13-nixos-26-11-upgrade/vpsadminos-org-configuration`.
The [plan](plan.md), [design](design.md), [state](state.md) and [rollout](rollout.md)
record individual execution and recovery. The user confirmed in chat that the
rollout can proceed over SSH without an independent console route. If the
builder fails to return, stop downstream work and notify the user.

Review the whole range
`99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9..da9f12e1c9d7c5c4782544520437a027de993735`.
The former is freshly verified remote master and the latter is the clean
candidate. Use `git diff <base>..<head>` from the configuration worktree.
The five commits cover separate updates for each of the three named inputs,
a compatibility cleanup for three nginx hosts, and the shared SSH-key removal.
The 26.11 release commit includes its declaration and generated lock. There
are no migrations and no prior feature deployments. The intermediate local
lock-only release commit was replaced before publication.

Review risk is high because this changes live boot generation selection,
host service compatibility and root SSH authorization across thirteen
machines. Review all four lanes. Reviewer is retained `reviewer0`,
`gpt-6.2-sol` with `xhigh` effort. Check exact boot/profile/artifact identity,
the builder self-reboot, runner job drain, revocation and exposure on rollback,
and the conditions for serial continuation. The upstream hosting nodes,
runner registrations, unrelated credentials and platform source are outside
scope.

## Documentation inventory

| Topic | Reader and class | Source and applicability |
| --- | --- | --- |
| Runner job drain, cleanup and supported listener | Runner operator, operations | Existing `configs/gh-runner/README.md`. Runner module and checked-in scripts are unchanged. Current candidate retains existing role and flags. |
| Upgrade compatibility, order and recovering generations | Configuration and operations maintainers, individual rollout | [Design](design.md) and [rollout](rollout.md), supported by actual per-machine baseline and independently evaluated closures. Boot and workload proof remain pending. |
| Pin mapping and selected versions | Configuration maintainer, reference | `flake.nix`, `flake.lock`, and the repository's existing daily-update workflow. The channel names and daily workflow contract still apply. |

No maintained product documentation was added. Configuration source carries
the current release declaration. The recorded scripts and old closures relate
to this individual rollout and belong in the session records.

## Known issue to assess

The pinned confctl exposes a pre-existing lock-node lookup discrepancy in
per-machine input reporting. It reproduces on the base, and the actual
machine inputs are selected using their resolved root-path bindings. It
affects display, status input comparison and the revision in
`/etc/confctl/inputs-info.json`. Check the impact on the deploy path. After
boot, use the expected toplevel path, the NixOS revision and clean
configuration metadata for identity. Changing upstream confctl or the
established dependency graph is outside the requested configuration change.

## Configuration evidence

See the [implementer's configuration evidence](configuration-review.md)
for the complete generated-update series, lock graph, changed files, migration
inventory, quick checks and known gaps.

## Cache successor review

The initial reviewed commit `da9f12e1c9d7c5c4782544520437a027de993735` was
booted on the builder and cache. Builder role checks passed. Cache
`nix-serve` listened but workers repeatedly failed importing `Nix/Config.pm`.
Nix 2.35.6 omits the Perl bindings supplied by Nix 2.34.9. The current
cache serves again under the new OS with the exact previous known-good
server executable selected through one temporary systemd runtime drop-in.
Signed metadata and a bounded NAR fetch passed using the current daemon
and existing production signing configuration.

The new exact branch range is
`99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9..a754571a238879eeb4346bcc61b95e05e595c88d`.
The original five commits remain unchanged and are ancestors of the sixth.
The successor adds two lines to `cluster/org.vpsadminos/int.cache/config.nix`
to override only `nix-serve`'s package dependency to Nix 2.34. The original
generation is deployed and remains recorded. The selected flake inputs,
Nix daemon, cache API, authorization, store, state and other hosts'
configuration are preserved. No migrations or new pin stream were added.
See the [successor design](design.md#cache-worker-failure-and-successor-rollout)
and the [runtime recovery evidence](rollout.md#serial-activation).

Risk stays high due to role availability and cross-version daemon access.
Affected lanes are general/history, architecture and repetition, scope,
and risk/compatibility. The retained reviewer handles the successor and
assesses whether the accepted earlier lane evidence is still applicable.
The verification requirement remains exact committed closure, builder first,
then cache, and each other host. The private service dependency is the
lasting constraint and its rationale is next to the line that selects it.
The individual diagnosis and recovery stay in the rollout records.

## Integration follow-up after the automated pin update

The fleet completed and passed acceptance at deployed Git revision
`a754571a238879eeb4346bcc61b95e05e595c88d`. The user subsequently chose
“Merge the verified deployed pin.” Master advanced independently to
`6b0fd211549c2fa38cbd98d000949cf1a79135ed`, selecting staging `ce7d6e43`.
The integration candidate is `6a00190129599fcaa1099a7ea54e89cbef15ac1a` above
that exact master. It preserves the exact deployed tree
`aac3556acfdfa56261c15a8be5c8bed3d47c93f9` and lock blob
`24f1304d2315ae22402cd41fd8e96132e574aa24`, including selected site
staging `9f346619` and its nested container pin.

The only newly authorized history effect is selecting the verified older
site pin over the daily generated commit on master. Review the rebuilt
linear range against the previous six-commit range, the lock graph paths
and their byte-identical result, the independent derivation comparison,
and migration and repeated-stream disposition. The deployed Git SHA and
its exact realized paths keep their original attribution. Inspect the
evidence for any change beyond the producing Git revision embedded in
the closure provenance. Report whether the integrated descendant
represents the live feature lineage and whether any final verification
or review concern remains.
