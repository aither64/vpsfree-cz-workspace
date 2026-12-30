# Stable .123.1 unused-build proof — bounded evidence handoff

2026-12-30 · implementer3 · inquiry complete, submitted for lead acceptance.
**Result: the unused-build gate remains unproved.** No complete authoritative
retained/reachable generation and rollback inventory was supplied in the
existing evidence. This note identifies its source, required joins and owner;
it is not an absence, release or qualification claim. .113 stays closed.

## Existing evidence and authoritative enumeration source

* [Stable preparation evidence](stable-build-evidence.md), publication/consumer
  section: no complete inventory obtained. Implementer0 confirmed this existing
  gap directly; its historical aggregate/public status/uname observations do not
  establish retained-generation or artifact absence. No running-version query
  was repeated for this inquiry.
* Configuration source **`8db194629ea9bc88184ac140ad657f132b393cee`**, already-local
  `refs/remotes/origin/master`, documents `confctl generation ls --local --remote
  <machine>` in `docs/operations/log-reader-access.md:9–18` (regular blob
  **`9d9b5b548ede6b3f612c9da9ce2b62910dc8869d`**). The actual example concerns one
  logger container and retains the matching prior local build for rollback. It
  identifies the tool route, **not** a fleet-wide inventory result, complete
  machine scope or authority to access hosts. Bare configuration HEAD
  `86e19685313270d88e4db30038c056ce4b807abd` is older and lacks this page; no fetch
  or source update was needed to read the supplied exact local ref.
* Confctl source **`cc40679d267165aecfa569128438bb55fe910268`** explains the route:
  `lib/confctl/cli/generation.rb:123–154` joins remote machine status generations
  and local `Generation::BuildList` records. `machine_status.rb:58` passes each
  machine's profile to `generation/host_list.rb:7–57`; that enumerator reads the
  profile target and every `<profile>-*-link`, its toplevel link target, timestamp
  and kernel symlink. Its display version is parsed from the kernel path, **not**
  source/build identity. `generation/build_list.rb:19–35` can reject unsupported
  legacy records while leaving their records/GC roots intact. Capture warnings,
  excluded records and inaccessible machines as gaps, not empty results. This
  source read does not prove which confctl version an operator will use.

No confctl command, host query or remote operation above was executed. Complete
source data must include both deployment-side retained local build records and
host profile/boot/rollback artifacts; a formatted version table alone is not the
authoritative source. The enumeration must account for booted versus current
profile, pending/default/fallback boot entries, alternate profiles and retained
rollback/recovery inputs not represented by ordinary system-profile links.

## Exactly what the .123.1 checks need

| Check | Existing local evidence / missing proof |
| --- | --- |
| Generic stable/default | Existing QEMU evaluation with no selector resolves `6.12.123`, build 1, for built-in and external ZFS. It proves source selection, not deployment or fleet role coverage. |
| Version-only | Existing `boot.kernelVersion = "6.12.123"` evaluation defaults build revision to 1 in both ZFS modes; this is also a consumer of the same slot. |
| Explicit | Existing `boot.kernelVersion = "6.12.123"; boot.kernelBuildRevision = 1` resolves that same slot in both modes. Actual per-machine overrides/package pins must be checked too; an unstable or other role label cannot exclude an explicit stable pin. |
| Effective production selection | **Missing:** authoritative machine/role scope, exact deployed and intended configuration revisions/locks, effective defaults and overrides per machine, selected kernel version/revision and source/output binding, including built-in/external ZFS. A generic test configuration is not this inventory. |
| Retained/reachable artifact and rollback consumers | **Missing:** complete local+host generation enumeration for that scope, current/booted/pending/boot-menu/fallback and retained rollback/recovery joins, exact toplevel/kernel/module/source identity, failures/exclusions and evidence time. Reuse the lead-owned running snapshot; do not infer missing artifacts from running-version labels. |
| Historical/shipped-slot status | **Missing:** owner confirmation backed by deployment/artifact history that the old `.123.1` slot has no shipped/retained dependency in the declared scope. Unknown/unreachable or unsupported generations remain gaps, not a basis for rewriting an immutable slot. |

Selector evidence is `stable-build-eval.nix:36–42`,
`stable-build-{base,candidate}-eval.json` and
`stable-build-eval-comparison.json`. Reading the existing JSON again verified all
six stable/version-only/explicit rows per revision, with one common source drv
per revision:

* OS base `cf0d9de03569c7c19d45c17d8ec2f3f64ed02d5d` → old Linux
  `22b531a15b21fb6631fecb059e1684163570d626`, source drv
  `/nix/store/abr0d9dagh8km3h57v6kapjjlxjcidfk-linux-22b531a15b21fb6631fecb059e1684163570d626.tar.gz.drv`.
* OS candidate `35d5885d1c0c48f2b1245afdd8658519ffb03c83` → new Linux
  `9247251ccab9bf29ca3811515c5e2ea2ec2fba2e`, source drv
  `/nix/store/drv8cqlzlxw0x5gf4jfhsks3j8awnk26-linux-9247251ccab9bf29ca3811515c5e2ea2ec2fba2e.tar.gz.drv`.

At that OS candidate, `os/modules/config/kernel.nix:124–153` defaults the version
through the selected package set and build revision to 1, with package binding
checks. `os/modules/misc/version.nix:12–29,281–295` emits
`etc/vpsadminos/security-evidence.json`: the source commit is reported only when
the actual kernel source matches the selected source drv and output, otherwise
null. The booted copy is under `/run/booted-system/etc`, not mutable `/etc`.
Correlate such metadata with each exact retained closure/kernel/source binding;
it does not itself enumerate other generations. Missing/old/null metadata needs
artifact provenance, not a guessed build from a release label.

## Owner, limits and stopping point

**Next owner: lead**, for complete inventory scope, authorization and operator
evidence collection/reconciliation, or an explicitly accepted delivery blocker.
This package has no host-access authority and requests no new query here.
Implementer0 retains exact archive and staging compatibility work; successful
source/selector checks or archive verification cannot close this separate gate.

Checks performed: read the supplied local Git objects and peer gap reference;
verified documented route mode/blob; parsed existing selector JSON and asserted
all 12 rows and source-drv equality; checked this note's whitespace/references.
No evaluation/build, production access, new running-version query, remote write,
publication, product edit, commit or migration. Only this session note was added.
Stop after this handoff; do not start an inventory campaign on current authority.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-nfs-hard-mounts-team/)
