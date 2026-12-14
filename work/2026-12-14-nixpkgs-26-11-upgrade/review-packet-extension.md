# Review of the vpsFree workspace extension port

Package E in [design.md](design.md). Worktree
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/vpsfree-dev-workspace`,
remote vpsfreecz/dev-workspace, target master, base
17a05f25385a49b62007db87c1a0313e8f2b5613. Complete series:

- f4941b190e79441824676551afc079220b173636 nix: qualify the extension and devcluster fixtures on 26.11
- 3cf2ea936ab49d41de7883737d1fc463e989e302 nix: use the qualified 26.11 KB runtime

Review the complete range. Five paths are flake.nix, flake.lock,
dev-clusters/vpsadmin/flake.nix, test/migration_test.rb and
test/support/kb_snapshot_fixture.rb. One final update per stream.
Earlier failed D candidates were never committed in E. The older
unpublished K-selection commit was amended. No migrations, deployment,
release, production parser/adapter changes or lifecycle effects.

Root package set is 26.11 ff8c1669. Standalone runtime selects published
D f52e2d03 with passing ordinary and extended hosted checks. The final
workspace's distinct paired runtime override is reviewed with P.
vpsAdmin a2c7a56f follows retained exact cluster OS ecec859f, both
stable OS leaves select ff8c1669. The fallback uses the same published
provider. Related WebUI and status follows preserved. Published K
e0b6bed uses vpsAdmin 1fe3b39d with explicit OS ecec859f/26.11 and
retains separate tools package set. Source receipt stays schema 1.
Actual K supports old real schema-1 process receipts and now emits
schema 2. One shared synthetic E fixture omitted the schema that old
K always wrote. Add schema 1 to exercise real retained compatibility.
The namespace migration test checks exact current D ready schema-4
worker-binding as out of scope for the existing legacy schema-1
migration helper. Retain all other corpus handling and fail unfamiliar
valid schemas. No new reader, writer or recovery support. Process
receipts and migration behavior remain owned by existing runtime docs.
A source revert restores pins; real schema-2 runs require their owning
controller until their effects finish. No runtime downgrade is implied.

Quick exact-head evidence: Nix/Ruby parse, whole diff, exact locked
metadata/subtrees, no-build check and multiple package/provider/host
derivations. Actual published K launcher and source-receipt paths match
E, and installed launcher help passed in an empty environment. Native
isolated Ruby check passed six fixture suites (37 tests, 287 assertions);
legacy migration assertions passed (7/193) and predecessor 1/9. Other
existing relevant tests passed at proven unchanged inputs.
Organization-source and rejects-invalid-site-config build checks passed.
The devcluster-check app built, full invocation pending review. Actual
bridge guest configurations use cache-qualified kernels and known
already-materialized source IFD read only. Host-migration VM uses
different cache-proven stock 6.18.67. Long exact E checks include
normal hosted application/devcluster and isolated host-migration VM.
No real instance or installed workspace action.

High risk in host/runtime composition and retained recovery compatibility.
Review general, architecture, scope and risk. Existing guides remain
authoritative, checkout attempt evidence here and in state.
