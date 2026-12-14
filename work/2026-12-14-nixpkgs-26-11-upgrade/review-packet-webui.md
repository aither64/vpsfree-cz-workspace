# Review of the WebUI 26.11 inputs and Node toolchain

Package U in [design.md](design.md). Worktree
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/vpsadmin-webui`, branch
`dev/2026-12-14-nixpkgs-26-11-upgrade`, target main. Verified actual base
7d5866a24e15d63e01f216edc7326cbb277ecb9f matches the live default
at release. The initial local worktree was fast-forwarded to that
baseline before changes, from the older ref stored in the registration.
Full series is one commit b7f33a90f7aa8608a6b43206ef22de2cfcd5cff7,
“flake: qualify the WebUI on NixOS 26.11”. Use that range to review the
full ten-file diff. One source/lock release and its required toolchain
and guidance adjustment, no repeated streams, obsolete history,
migrations, deployment or release.

The root is Nixpkgs ff8c1669 (26.11) and the existing exact vpsAdmin
input becomes published 528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38 for
the legacy PHP fixture's structured FPM settings. The fixture follows
the root rather than vpsAdmin's inherited standalone 26.05 OS. Verify
its real output and distinct package/build boundary. The root supplies
Node 24.22.3 and npm 11.19.1 in the same Node major as the original.
The package markers and checker align with that exact official toolchain.
CI uses the existing marker. No runtime, SDK, npm locks, application
source, workflows, state, production selectors or UI changes. REQ-068
and REQ-069 scope. Undo source and generated pins with markers together.

Quick checks: exact locked flake metadata and both packaging derivations,
12 true build-free module assertions including legacy coexistence. Exact
Nix shell version check accepted 24.22.3/11.19.1 and rejected old npm.
Monitor e95a5bba-73c0-4bfc-ac8e-6afd2c6e7c29 passed pinned npm ci,
design audit (270 routes, 80 API modules, 437 documents), typecheck,
392 Vitest files and 2874 tests, 67 BFF tests, Vite build and repository
audit thresholds. Existing React Router findings (one moderate, one
high) on unchanged npm dependency locks. BFF audit reported zero.
No actual Nix package realization or synthetic WebUI VM yet. Candidate
frontend/BFF plus provenance and package/source-contents checks will be
built after review. Normal PR staging follows the project's rules and is
separate from any merge or deployment. No deployment approval inferred.

README and current DEVELOPMENT and VERIFICATION guides own contributor
toolchain and check instructions. Preserve old historical result and
package-test fixtures. Keep the dated repository work-log entry truthful
and distinguish pending VM from passed build-free checks. Medium risk
given NixOS fixture coexistence, BFF build and supported toolchain. Review
general, architecture, scope and risk.
