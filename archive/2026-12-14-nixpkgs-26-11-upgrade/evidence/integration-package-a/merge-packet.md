# Package A fast-forward preparation

Prepared for lead integration under the released design. Each registered
feature worktree is clean on branch `2026-12-14-nixpkgs-26-11-upgrade`.
The GitHub SSH reads before and after the checks were identical.
Each remote symbolic HEAD points to the approved target and resolves to its
exact base below. The base is the merge base and a strict ancestor of the
feature. The exact final comparisons are captured for all five repositories.

| Repository | Approved target | Remote target | Published feature | Commits ahead |
| --- | --- | --- | --- | --- |
| blog | `main` | `87e0667eb542b62a48a6ccedf9c50622698e5354` | `c35d6cc90af00b1adce073997cacac5620857499` | 1 |
| security-advisories | `2026-07-13-security-advisory-automation` | `5edb29b36cde83750663d6810120209932f192be` | `957d1ee3e9fcaacf670ade276a54bae7dbaf836a` | 1 |
| vpsfree-sms-gateway | `2026-06-15-vpsadmin-events` | `af7b3fafb780c849ae03e31712128ecb0749ec0b` | `af5bba33b031af91c15829b54ec7c70406140267` | 1 |
| vpsfree-notification-templates | `master` | `fae2038d6dedfb94ebfe22bbc31fc483eca1d640` | `3b2941ee798b1d09dd1e88cb33c16a227960eb70` | 1 |
| web | `master` | `7fec3e3ccc5a1aa41bad7f06f83d01fa6cd15fe9` | `b6dc90da30b3ef87b7f16a704b381a68dfef7487` | 2 |

The per-repository folders contain the complete oldest-first series and
final binary/full-index patch, stable patch IDs, graph delta, exact tree
OIDs, two SSH receipts, hook inventory, quick command output and captured
comparison. There are no migrations, schema changes, repeated pin streams
or obsolete commits. Published reviewed content remains untouched. Target
drift is zero.

## Blog

One commit updates the root Nixpkgs selector and generated lock together to
26.11 at `ff8c1669a92f2e940794464130164ea73ed8c9a6`.
The author and deployment guides retain the same entry points. Both
Linux site outputs evaluated, `nix-instantiate --parse flake.nix`
and `git diff --check` passed, and the repository's configured
`.githooks/pre-commit` checked 125 bilingual article bundles. Exact
feature CI `49315881140/1` job `151745691275` passed site, release, and build
steps. [History and verification](blog/) · [Direct pin review](../../review-packet-direct.md)

**Production side effect.** GitHub confirmed `main` is protected. A push to
protected `main` builds and packages the exact release and enables the workflow's
`blog-production` upload job. Activation also depends on the existing installed
publication policy. The exact feature's deploy job was skipped, so that
success provides no production upload or activation receipt.
[Protection](blog/main-protection.json) · [Feature workflow](https://github.com/vpsfreecz/blog/actions/runs/49315881140/attempts/1)

## Security advisories

One commit updates the root Nixpkgs selector and shell lock to
`ff8c1669`. Both Linux shell outputs evaluated. The existing README still
owns local and workflow commands. In `nix develop` with the frozen bundle,
Overcommit signature verification was on, `bundle exec overcommit --run`
passed, RuboCop found zero offenses in 31 files, and RSpec passed 399 examples.
The executable post-checkout, post-merge and pre-push hooks are installed.
Use the pinned Ruby/bundle shell for lead Git hook execution. Exact feature
CI passed RSpec `49317413637/1` and RuboCop `49317413459/1`.
[History and verification](security-advisories/) · [Standalone review](../../review-packet-standalone.md)

## SMS gateway

One commit updates the root Nixpkgs selector and lock to `ff8c1669`.
The existing fake-driver and durable-queue development documentation
still applies. Both Linux package derivations evaluated. The local
Go 1.27.4 check used Go, wrapped GCC and binutils selected from the exact
flake input. `go test -mod=readonly -count=1 -json ./...` passed 17 tests
across the two tested packages; the server command package has no test files.
Fake modem and SQLite fixture tests made no real modem calls. The earlier
exact-head package receipt `6efc877c-153b-420e-965b-927dccfb4497` records a
native package success and both executables. There is no tracked workflow.
The native output is not currently present in this store.
[History and verification](vpsfree-sms-gateway/) · [Direct pin review](../../review-packet-direct.md)

## Notification templates

One generated lock commit preserves vpsAdmin `9fc0648a` and selects
nested vpsAdminOS `ecec859f` with its exact transitive follows and 26.11
Nixpkgs `ff8c1669`. The branch changes no template bytes. The README
still owns checker and consumer instructions. The only exported package
platform is x86-64 Linux. Its default package and flake check evaluate to
the same derivation. After exact source prefetch, the ordinary
`nix run .#check` passed 77 templates and 393 files. Exact feature
CI `49326822891/1` job `151784832165` passed the flake check.
[History and verification](vpsfree-notification-templates/) · [Original review](../../review-packet-web-templates.md)

## Web

`ce2ad89c` updates vpsAdmin to `a2c7a56f` and nested vpsAdminOS to
`ecec859f`, with 26.11 Nixpkgs via the existing follows. `b6dc90da`
separately updates the disposable VM readiness probe to version discovery.
The later commit changes no pin. The README and test README remain the
authoritative site and test instructions. Both Linux default packages
and the native validator derivation evaluated, pinned PHP 8.5.13 passed
the registration validator, the Ruby helper passed syntax, and the
fixture selector discovered `web`. Retain corrected exact-head VM
`49336652676/1` job `151820195453`, which passed validator, integration
and summarization, and the recorded exact native package/Composer check.
These receipts replace the old HTML-readiness timeout at `ce2ad89c`.
[History and verification](web/) · [Original lock review](../../review-packet-web-templates.md) · [Readiness review](../../review-packet-api-readiness.md)

## Guarded integration handoff

The lead owns the integration. Use a disposable clean target checkout at the
recorded exact base and ordinary repository hook environment. For each
repository, verify SSH origin, feature, symbolic HEAD, target, cleanliness,
and `git merge-base --is-ancestor BASE FEATURE` again within its own short
claim. The permitted mutation is `git merge --ff-only FEATURE` followed by
an ordinary tag-free SSH push of the exact feature OID to the specified target
ref. Require remote target and symbolic HEAD to read back at that OID, then
release the claim before observing CI. On drift or hook refusal, stop before
the push and reconcile any effects. Blog's protected-main upload can run and
Web's default push matches its VM CI path filter. Keep all feature refs.

No checkout of an approved target, claim, merge, publish, dispatch or
manual deployment was performed during this preparation. The tool receipts
retain the initial offline shell refusals, incorrect notification platform
probe, missing SMS compiler, and transient comparison lock refusals. Each
was superseded by the scoped passing check or captured comparison above.

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-nixpkgs-26-11-upgrade/)
