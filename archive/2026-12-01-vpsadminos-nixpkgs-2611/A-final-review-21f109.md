# Package A final-series review: tracing BCC interpreter binding

**Ready for lead-owned four-lane review of exact 762..21f.** All intended source
changes are committed, normal hooks and the accepted static checks pass, and the
single corrected clean-head metadata/source-wiring projection passed and was
consumed once. Source/index remains clean. Reviewer has not been invoked.
No additional evaluator, physical/store/runtime operation, CI action, push,
publication, root mutation or cleanup ran while consuming or preparing this
packet.

This packet advances the review target from the unchanged, accepted
[d7 complete-series packet](A-final-review-d7d09.md), 51,970 bytes, SHA256
`32d2824d12a661e3736f23e5eb6dbf1d141ab59be7ea5351778dc3e586cb0b8c`.
Lead records reviewer0's ZERO FINDINGS for that exact eleven-owner prefix and
its subsequent publication. Reuse that accepted prefix review only after
independently verifying the literal prefix equivalence supplied here. Review
the new tracing owner in all four lanes and conclude on the complete twelve-
owner history, path/mode inventory, dependency-update streams and migration
lineage. Unchanged prefix code need not be reviewed again line by line.

## Exact target and authority

- Session `2026-12-01-vpsadminos-nixpkgs-2611`; shared plan/state/design and
  A-artifacts are in this directory. Lead owns acceptance, tracking, review
  invocation and later operational releases.
- Repository `git@github.com:vpsfreecz/vpsadminos.git`; worktree
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final`.
- Base `762597fcd54f39d3128528744f5b936673adf2ef`, tree
  `f88ab2ff898d6dad546a7f00fd5dbacdbb408c8c`.
- Head `21f109682cca2df8faadd1742669fae8be914bf8`, tree
  `af615e55c69dee84d5bcd9d10190116073f82e7d`; direct parent/published prefix
  `d7d09a01cf08970746eccdf9c5a25dbd127bfbaa`, tree
  `ef7b4eae2c3bede28fe5c2c5c6c78757d1df5fbe`.
- Clean logical-index SHA256
  `e7c36e021c3a00e71c47f38d55c22b38c6287be929bd228bb91590ba825fbce7`.
- Twelve logical commits, 166 distinct final and owner-union paths: 157 present,
  nine deleted; name statuses 137 modified, 20 added, nine deleted.
- **NO MIGRATIONS**, freshly inventoried across all twelve owners and complete
  final added content. No repair/fixup owner or diagnostic source residue.
- Authority is the lead's distinct-owner/no-fold release and final observer
  brief SHA256 `c28597ebf2dc9ca1ae2aa555423afee9b73753588774f6e0ea4ec2ebca451788`.
  The earlier 165-path expectation was explicitly corrected to 166. No prefix
  reconstruction, K version change or remote ref update occurred.

Overall series risk remains **high** because the unchanged prefix affects
host/node behavior and public Nix/test interfaces. The new owner is a bounded
test-fixture package-binding change with unchanged security assertions. Use all
four lanes: general; architecture and repetition; scope and proportionality;
risk and compatibility. Retained reviewer0 is review-purpose/read_only,
`gpt-6.1-sol`/`xhigh`, roster state ready. Lead must verify actual availability
and independence before invoking that member without setting overrides. Read
mandatory-change-review and all four lane references; review directly without
nested agents. Explicit history/update-stream/migration/documentation conclusions
remain required.

## Problem, correction and exact scope

Main CI [48724004971/attempt 1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48724004971/attempts/1)
at d7 remains FAILED. Build/cache, ZFS parity and toplevel passed. The native
suite finished 106/107 expected successes; only `kernel/tracing-tools` failed.
All nine tracing examples ran: eight passed, example 6 failed at the first
`from bcc import BPF`, before BPF compile/load. Its remaining BCC subcommands
were unrun; later perf/descriptor examples passed. The artifact and exact
timing/guest/kernel/toplevel identities remain in
[the unchanged extraction](A-main-ci-d7-tracing.md), 10,916 bytes, SHA256
`2083655f1294dea60f33a2fbae46eb555a41d4d4d461d2a9cd6c942bb273307a`.
Raw artifact 16500997990 is 2,621,637 bytes, SHA256
`72adbc1bbc5c4903d2bc1275a21220baf87c7132cf24c23e455c1f2625479a12`.

The supported invariant is that BCC interpreter, module and native closure come
from the kernel-selected package set. The previous three helpers manually
joined a kernel-pinned BCC output to an outer package-set Python path and
interpreter. The correction creates one
`config.boot.kernelBuild.pkgs.python3.withPackages (ps: [ ps.bcc ])` environment,
uses its Python in all three helpers and removes their three manual PYTHONPATH
lines. Host Python remains available for unrelated tools, and the original
`boot.kernelPackages.bcc` CLI package remains in `tracingPackages`.

The only new-owner path is `tests/suite/kernel/tracing-tools.nix`, +4/-6,
mode 100644 unchanged. Blob
`1c0b74bbe1382eb31d2395dec72039c542d78b30` →
`7cfc633f79f80bd3a58508a82aeb267b4f1da3fb`; new source SHA256
`0436ae7e74a294122b1ef9d6b8d0ab75afaa8da997198b7fbe57c790c52fb457`.
Full-index narrow patch is 1,923 bytes, SHA256
`c41a2ca0605fdf962d426f065dca53be6e0ede51cfc9d9ab344990a1468b4d53`.
A mechanical source comparison proves every other tracing byte unchanged:
helper payloads, CLI tools, container security/store sharing, event order,
scheduling, assertions, all nine examples and timeouts. No package/pin,
workflow, generic framework or production runtime switch changed.

This fixes a brittle consumer contract; it does **not** prove the historical
d7 failure was a Python-minor mismatch. The current observer's host Python
3.14 metadata is not the historical runtime. The historical artifact includes
Python 3.13 evidence, and no physical BCC layout was observed. Do not equate
the interface rationale with a captured historical root cause.

## Quick checks, immutable failures and fresh projection

Pre-commit checks passed on exactly the bytes now committed at 21f:
syntax-only Nix parse, nixfmt, one-path whitespace, three source-rendered shell
`bash -n` checks and three embedded Python AST checks. The source assertion
proves only the one binding, three interpreter substitutions and three path
removals changed. Normal active Overcommit Nixfmt and KernelEntryCorrectness
hooks passed; commit-message hooks passed with a nonblocking 72-column warning,
while every line satisfies the repository's 80-column maximum. No hook bypass.
Those unchanged static/rendered artifacts were hash-reused, not rerun by the
metadata continuation.

Preserve these distinct unsuccessful boundaries:

- `bcc-layout-1`: metadata PASS, exact lc4q BCC local validity FAILED; physical
  module layout and dry plan unrun. Consumption SHA256
  `9fd6fda3e26f938015dbd851c03353338590f9d3569375663bd51fe6513f7ecb`.
  It does not claim the output remains unavailable after that historical check.
- `bcc-binding-1`: metadata observer FAILED before JSON with module recursion;
  no product identity or helper-count result. Its container final-package-list
  traversal re-entered the host module fixpoint; line 94 was the force site.
  Consumption SHA256
  `20d59a67a1560013940f3bf452d9e4eb88554e39a2bbefb74ed65c410d453a79`.
- The stale design SHA1693 contradiction was explicitly superseded; its original
  receipts remain unchanged. The binding-2 pre-seal statement-order draft was
  caught statically, preserved and corrected before handoff; it never ran.
  Neither is relabeled as a successful evaluated attempt.

The single corrected `bcc-binding-2` run passed once at clean 21f: exit 0 in
6,428 ms; projection exit 0 in 5,375 ms; stderr empty; wrapperException and
stillRunning null. Consumption is 31,893 bytes, SHA256
`5f5a03e23806df66a127b9f22de05111589b4da8609eff8d39903f9cee6f21d8`.
All 66 frozen inputs/core files, eighteen refs, source/index and three retained
root-link targets matched. Resource sample before evaluation was 56,099,430,400
memory bytes / 122,296,287,232 free bytes, above 16 GiB/5 GiB floors.
Ordinary daemon, declared environment once, offline/noIFD, jobs zero,
builders/substituters empty, substitution/fallback false, no lock update/write.
No build/acquisition diagnostic or physical/runtime operation occurred.

The actual existing `tests/kernel-specific/6.18.49/suite/kernel/tracing-tools.nix`
factory is named `kernel-tracing-tools`, with one literal machine and exact
kernel `/nix/store/nr7jr8kcd14dxvv88scgx6m7ffkxrz5y-linux-6.18.49/bzImage`.
The Nix observer reads only bounded host kernel/package-set metadata. It reads
no container config/package list, toplevel or test JSON. Observed values:

| Identity | Exact selected value |
| --- | --- |
| Kernel/package pin | 6.18.49 revision 1; Nixpkgs `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, SRI `sha256-ZFSdGT2a6iMRkmZY7tVc6Tuxuh2+udijk/COzwU+9Uo=`, source `/nix/store/qakjiwj73asprzx1j6zrh44va82qm9nj-source` |
| Python | 3.13.18, site `lib/python3.13/site-packages`; drv `/nix/store/k6sh2kxr6mv1y7n4dqfvra3bdf9l9pmi-python3-3.13.18.drv`; output `/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18` |
| BCC application and module | Same 0.36.1 drv `/nix/store/xir8c0m2zzacbhzl9w7rbbh8sg68rw5j-bcc-0.36.1.drv`, output `/nix/store/lc4qgpzjf5igdx57cbr3k27v980g3jjs-bcc-0.36.1`; module Python equals selected Python |
| Common BCC source | drv `/nix/store/9lyglxpz12sn12mc4qkivbjcwzpjz5bl-source.drv`; output `/nix/store/76v4cld9whm8n6bpgs59img7hpcgswnp-source` |
| Selected environment | drv `/nix/store/3kiirhacx55wsyrnwxr4ghl9hqdmmykp-python3-3.13.18-env.drv`; output `/nix/store/hzlab36app3qk9lfa2rjy75ahhda3545-python3-3.13.18-env` |

Application/module source, version and derivation equality passed. Outside the
module fixpoint, the wrapper bound exact committed source blob 7cfc633f and its
SHA256 to the projection. It proved one environment declaration, exactly the
three named helper definitions, one selected-env Python execution per helper,
no manual path/host/other Python, each helper once in `tracingPackages`, and both
containers receiving that same value. Rendered bodies equal the previously
checked artifacts byte-for-byte; all use hzlab's `/bin/python3`:

| Helper | Bytes | Preserved rendered body SHA256 |
| --- | ---: | --- |
| bcc-python-smoke | 367 | `b8254bce11ccdd2a58469eda599d8979309fb97554212b4ef617768de9e409a8` |
| bcc-perf-event-smoke | 1522 | `80463126c76148dfec7c72ca67a2d31a681302fd096555deb907c922934846db` |
| bcc-isolation-smoke | 3716 | `891e6f332d58c7265965f3548bc1630c2fc30a4408ba7b04aef5d0081fb40866` |

PASS means metadata plus committed-source wiring only. It does not enumerate
final container package lists or prove physical module presence, import, native
load/compile, namespaces or runtime. No validity/layout/substitution/dry-plan/
realization/import stage was in this packet. Projected clean source path gyh0
is metadata; no independent new source NAR verification is claimed.

## Complete history, prefix and migrations

| Owner | Exact commit |
| --- | --- |
| H | `520d588da1cf3d1785174ff2ed8d2cab77d4b83f` |
| G | `1f0083da9a345cd827a7b53f40370aec8a409d31` |
| K v13 | `7bc10d35054c4aa4e3c0bd1f79695840ba77f10c` |
| V | `233e461a8d0a3a760859a71b1f809dd86eaf1563` |
| Gems | `0c6b6e1c2e28b0517e771a32c9c5df70d73c9f95` |
| Docs A | `1f3fb6c0b994fa998fceecd377a9d6e0adddce0f` |
| JSON | `db3854d5b5844f498aacdd2995da945ad0ebe90d` |
| Docs B | `4fc77347112e77044ab1c6ab98f8a7ba19f18234` |
| Perf | `a78fad77b4711192242a8e7924dc96077c3fd898` |
| Context | `9d90dfdcb15eb195ff334ee78991646f1bacfa53` |
| Compatibility / published d7 | `d7d09a01cf08970746eccdf9c5a25dbd127bfbaa` |
| Tracing fixture | `21f109682cca2df8faadd1742669fae8be914bf8` |

Fresh `rev-list`, raw commit/header/body/author/committer/date/tree records,
stable patch IDs and range-diff prove the first eleven are the same literal
objects as the accepted published prefix, not merely equivalent patches. The
new head's parent is exactly d7, whose tree stays ef7b4eae. Only the distinct
twelfth owner changes the previously untouched tracing fixture. Backup refs
`backup/2026-12-11-vpsadminos-2611-bcc-published-d7-implementer0` and
`backup/2026-12-11-vpsadminos-2611-bcc-traceable-implementer0` retain d7/21f.
No prefix messages, authorship, dates, trees or K versions were rewritten.

This owner repairs a pre-existing tracing consumer after the reviewed prefix
was published; it is independently meaningful and does not belong in retained
kernel identity owner K. The authoritative brief explicitly requires this
distinct commit. It adds no pin update or superseded owner. The earlier
eleven-owner reconstruction/consolidation remains exactly as reviewed.

Dependency streams remain separated by actual role: H host 26.11/3fdd,
G guest stable/26.11 4d32 and unstable f13, K retained39f with its own nested
graph. They are separate consumers, not sequential substitutes of one pin.
Gems remains one generated update owner with the accepted incoming/local union.
The whole lock remains byte-identical to d7, SHA256
`e32b2eeaa43a35fa1e0c40e22ef24fdcd3333f1d4975b34fb848a235dc102354`.
The tracing owner adds no repeated dependency stream. Reviewer independently
assesses those groups and any retained boundary; publication alone is not a
consolidation exemption.

Fresh final and all-commit path union both equal 166. Every before/after mode,
Git blob, full content SHA256 and touching owner is in `final.paths.json`;
deletions remain explicit. No evidence launcher, observer, receipt, `.gems`
file, fallback or diagnostic product edit is tracked. Exact d7..21f diff is
the one source patch above.

**NO MIGRATIONS:** all twelve commit path sets and complete final added content
were rescanned. There is no migration-named path or new migration/version,
schema/table/on-disk conversion or upgrade program. The same four textual
candidates remain: two PORTING/stateVersion/migration-guidance lines, an
existing activation comment and a compatibility fixture stateVersion. The new
helper binding adds none. Merge/release/deployment/external-use migration
provenance is N/A because the introduced inventory is empty. Supported upgrade,
persisted-state and recovery paths are not retired.

Fresh full-range `git diff --check` remains **FAILED2**, with the exact same
108 known literal nested-patch context diagnostics and stdout SHA256
`093a324b91cadeaf3dca49709697feb4cae3e6ba35381f5fcdb5b66814ae09fc`.
The other 164 paths pass with empty stdout/stderr. Only these exact exceptions
are used, with bytes/blob identity unchanged from d7 and the earlier owner proof:

- `os/packages/ruby/namespace-support.patch`, SHA256
  `debbbf304e6291c315892ffd9283803e6aa98ac81d40aa6b2332d3420a3c6494`:
  thirteen single-space blank-context trailing-space diagnostics.
- `os/packages/perf/0001-perf-maps-fix-index-lookup-and-removal.patch`, SHA256
  `115f4ffb5eb7a1aba5d3f75738998d0af589b8bc54b639bf98ff22e7d51091fc`:
  twenty-four trailing-space and seventy-one space-before-tab diagnostics.

No wildcard/third exclusion, normalization, attribute/policy or patch-byte
change. The full FAILED receipt is preserved rather than relabeled as PASS.

## Evidence inventory

Evidence root:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210`.
Files below are ignored/untracked local evidence. `bcc-review-21f/receipts.json`
also binds old failed observers, static/hooks, d7 final matrix/effective/guest
consumption, source proof, main failure extraction and accepted livepatch
reader receipts. Complete previous four original review findings/dispositions,
K v12 closure correction/K v13 parity correction, pin graphs and historical
receipts stay in the unchanged linked d7 packet; their code is literal prefix.

| Relative path | Bytes | SHA256 |
| --- | ---: | --- |
| `bcc-binding-2/binding-2.source.json` | 787 | `ffd514df45ea00380ea0cfc517e9848c8a0f1895f12cde3574bba2b7534ba8d3` |
| `bcc-binding-2/binding-2.spec.json` | 23988 | `a166eab6a6b38b0f9f2d8e0155ae6826c9736b58bb01350905cc6a688b3bff4d` |
| `bcc-binding-2/binding-2.run.projection.stdout` | 2155 | `6b822e9b654a9995bd505930cf2227eea3d5c2a3f02573144a442f5b9f150a96` |
| `bcc-binding-2/binding-2.run.projection.stderr` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `bcc-binding-2/binding-2.run.comparison.json` | 4578 | `d0fc642ee5bbedf35be92cd5e7272b64366ad2c0461aa8ffd45adf48126f8746` |
| `bcc-binding-2/binding-2.run.status.json` | 2540 | `da181a78939ff61dffcbbe268aeaec4dece04f68c0263fb3762c4f74c87d57dc` |
| `bcc-binding-2/binding-2.consumption.json` | 31893 | `5f5a03e23806df66a127b9f22de05111589b4da8609eff8d39903f9cee6f21d8` |
| `bcc-correction-1/quick-checks.json` | 5176 | `33a032ee1e208b33356c554562ef241c69b6d14f9cbb579486cf563ea63ed714` |
| `bcc-correction-1/traceable-commit.status.json` | 615 | `c1bf1a0440e7dc415b761ce42fd3b1c9275d215fb3718156836232a1168749fc` |
| `bcc-review-21f/final.full.patch` | 367708 | `90e743207a82df0e1ff9eb1a03a45c502f37baece7d69aab2187a5b72390bc9d` |
| `bcc-review-21f/tracing.diff` | 1923 | `c41a2ca0605fdf962d426f065dca53be6e0ede51cfc9d9ab344990a1468b4d53` |
| `bcc-review-21f/final.history.log` | 28609 | `19eda581d9b38fc94d20a124443676d78c3174ce5652528c8edf99ae697541a2` |
| `bcc-review-21f/final.history.json` | 39498 | `d1e40763f7d0bde9d1621e985e97e9a7cdc29acd6fac4e39259155bfc82b3fec` |
| `bcc-review-21f/final.paths.json` | 76322 | `e3f05d38299749413c2bb02617bae164d0bc620325c45c864346337fd4c72af5` |
| `bcc-review-21f/final.name-status` | 6406 | `a01d73ebe623d3b8b722cf61ec228b89d542bb8ed631283ce312c282a05cf39b` |
| `bcc-review-21f/final.raw.nul` | 22508 | `8bf0ec8fb14459f575e06d5e655c7143da68c8f4c40f9357ae1d219ed6f14244` |
| `bcc-review-21f/prefix.range-diff` | 1009 | `b2408b55a3ede2e92cf18eaea8025f82556a3a37e1eac6b28c2d13f233405264` |
| `bcc-review-21f/prefix-equivalence.json` | 2163 | `22f5be6f3a1949db03c891597aeb2c3685dc081a10d1bcb229bb821bf877405e` |
| `bcc-review-21f/final.migrations.json` | 8705 | `2a12663b2540886a094c8f64377301e81704e3733d03ed86791392469a552a9b` |
| `bcc-review-21f/final.diff-check.json` | 1260 | `33b604876a2fb7b182d81f923f025d64e542ca39fd77a41b2b791b4a7ff62154` |
| `bcc-review-21f/receipts.json` | 3234 | `c7a20e58b074409b9cebeb396a2d0dc0fbf6f744b01da9325ff303b5e15a0de2` |
| `bcc-review-21f/review-source-proof.json` | 5890 | `0c3d2b1e63db1034876604c059dd44f985a326247673d9fb7b2ecc3a6e76c1e6` |

The source proof binds held clean source/index, all eighteen refs, three root
link targets, full lock, final inventory and evidence hashes. No store validity,
root target content/NAR or fresh remote query was used during this inventory.
Local remote-tracking feature ref remains d7; 21f has not been published.

## Documentation, compatibility and residual limits

| Topic → reader | Class / authoritative home | Placement and fidelity |
| --- | --- | --- |
| BCC fixture binding → test maintainers | owning helper source and commit rationale | One shared selected environment is explicit. No general product guide change is useful for this narrow fixture correction. No maintained docs or anchors move. |
| Port/guest/kernel/livepatch contracts → maintainers/operators | unchanged PORTING.md, docs/os/updates.md, docs/os/testing.md, docs/os/kernel-updates.md, docs/os/livepatches/*, docs/containers/nixos.md | Literal accepted prefix; existing supported upgrade/recovery constraints and source-versus-runtime distinction preserved. See prior packet's documentation inventory. |
| Investigation/run/review evidence → lead/reviewer/operator | individual execution records A-bcc-correction, A-main-ci-d7-tracing, A-livepatch-ci-d7d09-final and this packet | Temporary heads/checks/errors remain in session records, outside product overviews. No unsupported public guidance or historical incident backfill. |

The owning consumer is the reusable vpsAdminOS tracing fixture and its existing
kernel-specific registration. Providers are the selected kernel package set's
Python/BCC and standard Nixpkgs withPackages. The patch changes no public
testFramework/Nix-module/runner/API contract, dependency pin or external consumer.
No coordinated node update or persisted-state conversion is needed. It may
change tracing test/container derivations; actual container presence and runtime
must be tested later. Reverting the fixture affects no persisted state.

Keep these scopes explicit:

- The d7 main run remains FAILED; the correction does not rerun or relabel it.
  Current 21f focused tracing/runtime and main CI have not run. After accepted
  review, lead decides the existing focused `ci.yml` selector with suite `ci`,
  exact quoted `kernel/tracing-tools`, CI tag, prebuild and stop-on-failure.
  All nine examples and four BCC commands must retain their assertions/timeouts.
  Any import/compile/load/security failure stops without retry-to-green.
- The physical lc4q module layout/import is unobserved by the correction gate.
  The signed-cache fallback stays parked and is not authorized by this packet.
- The independently accepted d7 livepatch run 48724004987/1 remains PASS for its
  exact scope: nine members, 44 accepted unique runtime rows, 47 successful jobs
  and one explained ordinary placeholder skip; all producer/module/inspection/
  manifest/content/closure/source and configured-r2 admission checks remain bound.
  See [accepted handoff](A-livepatch-ci-d7d09-final.md), 18,025 bytes, SHA256
  `d874c9c3b6bfefd581fd9c803719a3e666f0c1f49e376daa503be1e8f38bcb54`.
  Retained48 passed release aging 1800 seconds; 113.7/120.1 passed development-
  short 300 seconds on AMD/Intel, not release-length aging. No 21f runtime or
  release qualification is transferred. Source-review-era 113.7 “unqualified”
  wording in the older packet remains historical; the later scoped d7 result
  does not establish full release qualification. Ordinary affected2e..d7 zero-
  selection/placeholder skip is not retained-target ordinary workload coverage.
- Actual olderBoot instantiation stays UNOBSERVED, with no admitted originalBoot
  object and a separate real-input/pairing obligation. Ordinary-r1/source-byte
  preservation evidence is not that instantiation; no acquisition is authorized.
- d7 matrix/effective-ZFS/guest projections stay attributed to d7. Their owning
  code, lock/pins and retained identities are unchanged; no fresh 21f complete
  matrix, guest image/tarball derivations or embedded-source edge result is
  invented. Historical retained48 three requisite NAR discrepancies remain
  full-closure reproducibility limits. Source construction56d6→b5nw, historical
  registration59jk and restored local-null identity remain distinct. Old FOD,
  j26/d0fc/a64 availability/source-NAR failures are preserved. Metadata is not
  independent source-NAR or historical full-closure reproducibility proof.
- Historical d2ed source1 FAILED before expression; source2 passed once with
  literal s03c path, root and independent 185,189,776-byte NAR/SRI proof. That
  proves availability only; its materialization allowance is consumed. Frozen
  34p source, historical source2 and exact ak39 tools roots stay held. Root links
  were checked without new store validity/NAR/closure queries. No acquisition,
  alternate source, root cleanup or lifecycle operation is authorized.
- Original Gate1 no-arg/script, tools/prep/extractor, wrapper/inventory, observer,
  source and reader failures remain FAILED at their own boundaries. Retained
  exact 3fav→ak39 tool realization/root and later owning closure PASS are separate;
  neither was repeated here. Old2e livepatch/main evidence remains historical.
- Source review is not runtime qualification, push/publication, default-branch
  integration, deployment or lifecycle approval. Keep the session open and
  preserve all refs, roots and recovery evidence. Lead owns review invocation
  and subsequent releases.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/>
