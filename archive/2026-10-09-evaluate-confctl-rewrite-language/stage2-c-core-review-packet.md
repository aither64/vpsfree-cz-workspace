# Stage 2 C core extraction review packet

Final committed-deliverable review is requested. Quick checks and active hooks
passed; no long tagged/package/reference integration has started.

## Outcome and boundary

The ordinary Go package owns CLI and hook-driver, with no bundled site source or
registry. Fixture composition requires an external site package and declaration
template. Tagged core conformance runs the actual external executable through
existing supervisor/SSH services; ordinary tests need no configuration package.

Accepted scope: [C handoff](stage2-design.md#c-handoff-packages-source-authority-and-publication-order).
State and plan: [state](state.md), [rewrite plan](go-rewrite-plan.md).
Core worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl`.
Configuration worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration`.
Session: `2026-10-09-evaluate-confctl-rewrite-language`.

## Exact revisions and history

Core merge base: `cc40679d267165aecfa569128438bb55fe910268`.
Affected parent: `719363dbce6d360db0eccbab6a694e026015d0c4`.
Exact clean core head: `4cc0d9592d49857da17028e2b55462c96b3f4060`.
Companion configuration: clean published `67e9be86bbb1bdfc369ba1ce194f60a4462b2af4`.
It was independently reviewed in all four lanes and packaged; see
[site review](stage2-c-site-review-report.md) and
[site package acceptance](evidence/stage2-c-site-package-acceptance.json).
Its SDK pin is `v1.0.1-0.20261010191747-719363dbce6d`; public SDK bytes/protocol1.0
are unchanged by core C. Keep B history/ref as the concrete consumer boundary.

One C core commit couples removal, explicit fixture composition and moved test
ownership. Earlier eight functional commits remain independently reversible;
parser and authority fixes are already folded into their owning commits.
[Committed-source receipt](evidence/stage2-c-core-committed-source.json) links
the exact final/affected diffs and their hashes. Complete chronological series:

```text
a57a9bd37827842e21c3e34693449d6eb57b8557 docs: catalogue confctl compatibility contracts
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 tests: characterize installed confctl executables
25ddde9bbd238f2cbcf355b677dfe7725664a160 experiments: add a bounded Go confctl prototype
f11172130d246f47b88d2cdc013e729a8547a10d Add isolated real-tool measurement fixtures
a3198567b705e74cf72805440c4163f8768fecd9 cli: use one registry for experimental parsing and help
44740724fa6f0d49f0dd71b623d1a76bd4d7b87c go: promote the experimental module to the repository root
da3dfea56bbe6e6306ae9d7a71659040ccda8da3 go: bind and compile executable extension declarations
719363dbce6d360db0eccbab6a694e026015d0c4 go: implement native configuration commands
4cc0d9592d49857da17028e2b55462c96b3f4060 go: separate configuration-owned site handlers
```
 No migrations, release, production adoption or
persisted-state conversion is introduced. No default integration is authorized.
Reviewer must explicitly assess whole-history consolidation and migration
provenance while retaining earlier unaffected findings/closures.

## Source and consumers

Freeze: `/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage2-c-core-source-freeze-v1.json`,
SHA256 `6038cbe3a5d54e7aa5f6829f78e35d37adfba8d6e2e8723a33b47b98c3326252`.
Fourteen paths remove `site/`, its command entry and root registry; update normal
and fixture package definitions; replace a file-backed test helper with private
fresh typed declarations; add `siteconformance` tests; update four owning READMEs.
CLI test edits only rename the declaration helper. Both conformance assertion
bodies and the complete original tool-wrapper block are unchanged.

Ordinary flake package/check imports stay configuration-independent. The public
SDK, loader/compiler, process/services, native configuration commands, module,
production Ruby/default package and all original41+B21 references/normalizers
stay unchanged. Historical real-local image recipes/evidence are retained.
No reverse core-to-configuration input, discovery, optional fallback, copied site
handler, new public helper API or wire/schema change is accepted.

External executable:
`/nix/store/bsyvycz8bhj36hpyn7b6mlyv2jcb10vk-vpsfree-confctl-ext-0.1.0/bin/vpsfree-confctl-ext`,
SHA256 `c4811ab6ae4c5504621f19aaae9f1c024805ce4d6e321268c433e3725b5c5118`.
Private template:
`/nix/store/q6pnmphm66r9dzg7xy30havs97hrz4vf-confctl-extension-fixture-template.json`,
SHA256 `632e7848824bca20f69ebeddd8b071d8a95b03b5398606afef770cf973bc27a4`.
Those are explicit later fixture/conformance inputs, never a normal core default.

## Verification and requested review

[Quick receipt](evidence/stage2-c-core-quick-checks.json): all nine stages passed,
including full Go module/vet/race,96 Ruby files/0 offenses and66 RSpec examples/0
failures; complete before/after source maps match. Per-stage elapsed is retained. No tagged conformance, new CLI/fixture
package or62-case comparison has run. They follow committed final review.
Required quick checks use declared Go1.26.5/cached Ruby environment with module,
vet/race, mandatory RuboCop/RSpec and Nix/gofmt/whitespace checks; source maps and
raw stage statuses are retained. No aggregate elapsed value is certified.

Overall risk: high for cross-project executable packaging/state/service contracts.
All four lanes apply: general, architecture/repetition, scope/proportionality,
risk/compatibility. Reviewer0 retains saved Sol/xhigh/read_only, exact thread
`01a12199-a802-7142-b4ea-972500f82470`; no override, fallback or nested reviewer.
Read mandatory-change-review and every lane reference, repository guidance and
this packet; inspect the final committed tree and full series directly.

The two conformance cases check state retention and completion-ordered errors;
the disposable SSH helper does not certify actual host/network behavior. Later
62 references remain bounded coverage, not29-command replacement readiness.
Configuration opt-in CLI pin/shell is a separate later slice. No deployment,
production cutover, benchmark, merge/release or session closure follows here.
