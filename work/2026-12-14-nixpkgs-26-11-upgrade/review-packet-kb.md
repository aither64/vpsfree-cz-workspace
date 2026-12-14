# Review of the KB runtime 26.11 port

Review K and its OSVM follow-up boundaries in [design.md](design.md).
Worktree `worktrees/2026-12-14-nixpkgs-26-11-upgrade/vpsfree-kb-contracts`, target master,
base 80dcb9796fe94d11136646cc951420aba860178b. Final local single
commit e0b6bed521da0fef4c499ef431bada9a9c2b6b4b, “Move KB runtime
fixtures to NixOS 26.11”. Use that entire range. Twelve updated paths:
workflow, flake/lock, recorded provider/OS metadata, fixture module,
the source/machine adapter and runtime verifier/tests. Source and
fixture changes are coupled to the exact selected graph. Earlier
evidence revisions were unpublished and are consolidated. No migrations,
release, deployments or new persisted receipt schema. Restore the
complete compatible artifact and source set for recovery under the
existing runtime contract. No live KB, staging, content or media changes.

Pinned vpsAdmin 1fe3b39d769ab563a59ec6506fea367b2ab37faa has the needed
Vinyl Cache, structured FPM and frozen gem changes. The explicit OS is
ecec859f124a3ceb6df0eced42f7d9993f5a54d5 and follows 26.11 ff8c1669.
Each workflow OS reference and contract revision agrees. Separate
tools Nixpkgs and media provenance remain. Flavor, topology, test
source and original phrases are unchanged. The fixture uses Vinyl's
actual socket and existing PHP pool settings. New OSVM performs common
root/data preparation and emits preserving rootDisk. The adapter checks
only the compatible descriptor shape or existing image-only layout,
rejects unsafe/conflicting identities before mutation, exclusively
creates first root with old checks, then calls common preparation once.
Retained paths validate rather than recreate. Verify cross-machine
collisions, partial failure, actual filesystem and receipt behavior and
no broad schema change. Updated synthetic reaper/start harness follows
OSVM's deferred workflow. The verifier retains checks for identical
kernel and prepared image options, reads native structuredAttrs and
accepts the exact supported FPM quoting.

Quick evidence: Git/Nix/Ruby syntax, semantic lock, actionlint, exact
outputs and four managed-page VM JSON evaluations. Exact legacy machine
focused errors reproduced only with newer OSVM before fix. Corrected
disk/lifecycle checks 8 runs/148 assertions, verifier fast fixtures and
strict media validation (4 pages, 8 variants, 12 scripts, 21 samples,
120 PNGs) passed. Exact native PHP-FPM parser and both actual projected
image derivations passed their preserved configuration assertions. The
tail probe passed 68 assertions. Corrected exact-head strict aggregate
passed all groups with zero failures, errors or skips, finishing with
60 concepts, 120 variants, 66 Czech and 61 English references and
120 PNGs (monitor 2a203cea-6ab7-478f-98b0-a41cd3cb9cec). Stop any unexpected local kernel build. Actual
node/service and stock guest image paths have signed exact cache
metadata. Long tests are exact page-runtime CI plus independently
documented disposable public launcher runtime-smoke with attestation
and owned stop/resume. Do not refresh media or use staging.

cluster/runtime-contract.md owns the existing deployment and recovery
behavior. Per-variant images and provenance are untouched. Only
candidate attempt evidence belongs in this packet and state. High risk
from guest disk/state, fixtures and launcher recovery. Use general,
architecture, scope and risk review lanes.
