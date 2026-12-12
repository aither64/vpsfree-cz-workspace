# Package integration observations

Current normal tooling package at92295259 prefixes runtime PATH with Git,
OpenSSH, Nix and glibc.bin. Public local status/generation queries invoke
`cat`, `realpath` and `bash --norc` through the existing process owner. Build/
retention/deploy composition retains those local consumers. NativeCheckInputs
Bash/coreutils cover tests but do not populate installed runtime PATH.

Before final normal package acceptance, ask the tooling owner to add the used
Bash/coreutils packages to that runtime prefix, then verify through the actual
installed package and confined fixture. This is declaration of existing used
executables; it introduces no full-environment equality or Bash provenance gate.
Current targeted telemetry review remains bound to immutable922; do not mutate
its source window while that reviewer is inspecting it. Fold the package-only
correction into normal tooling after the review, with ordinary hooks and focused
Nix checks. Final main imports own one shared M6 commit and all final sources.

## aarch64 build-only selection

Accepted immutable helper4a01fc2 source was selected with caller
pkgs.system=aarch64-linux, no crossSystem and max-jobs0. Fresh retained-catalog
Luna/low watcher ran one four-attribute Nix build. It ended native1/19.0145s:
target derivations evaluated and dependencies substituted, then uncached fixture
derivations could not realize without a configured remote aarch64 builder. No
local/binfmt fallback or target execution occurred. This is a platform
verification gap, not a package source diagnosis or a target build pass.
Artifacts: /tmp/2026-10-09-evaluate-confctl-rewrite-language-helper-aarch64-preparation.CWe5MW/
(build.stdout/build.stderr/build-status.json/batch-status.json plus exact expression).
Existing x86 package/VM helper evidence remains separately scoped.
