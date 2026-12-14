# snajpagent package source

The independent package slice is dev-workspace commit
`197393ea558e551873d23931832d813264b428ee`. The design base is
`c360567db432eb33fc7633094ec1f0e0489f7039`. Its parent
`77b3446fa24b7f41e741884c7ad33391c0fadc82` adds the separate resource sampler
and leaves all three package paths at the design baseline. The slice exposes
`packages.x86_64-linux.snajpagent`. The launcher can use
`${packages.x86_64-linux.snajpagent}/bin/snajpagent` when its package composition
is approved. The standalone output leaves package selection with the caller.

## Source and dependencies

- `git ls-remote upstream refs/heads/master` returned
  `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` on December 11, 2026. The
  package uses that exact GitHub snapshot with NAR hash
  `sha256-rZ0nl/phhFw55skL4fLP19YPKSVcT/wTIYtDzrY3rn8=`.
  [Upstream source](https://github.com/snajpa/snajpagent/tree/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c)
- `git describe --abbrev=0 --tags a7c2d628` returned `0.99.9`, whose peeled
  tag points to `8652f2915d5e6857f46d9e658e092176a0f244ca`. The flake
  snapshot has no Git tags, so the recipe passes `0.99.9-a7c2d628` to upstream
  make and exposes the full revision as `passthru.sourceRevision`.
- The package uses the upstream Linux development shell's libraries and build
  environment, including the patched `snajpagent-vterm` ABI. Its independent
  `nixpkgs` lock remains `dd3cfcafd3168dacca0c76edcb40f60247041ade` with NAR
  hash `sha256-T8KUB70oTLD9fjeCP0yS2gNVD4FiVTParnFUtZy42oI=`. The lock
  differs from the predecessor only by the two new nodes and their edge from
  the root. Existing Codex, Pi and site nixpkgs inputs and follows are preserved.
  [Upstream development recipe](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/nix/development.nix)

Once the native integration changes are published, composition can pin the
exact tested master-derived fork revision through dev-workspace's
`inputs.snajpagent`. The generic repository's
`checks.x86_64-linux.generic-source` rejects site-specific strings throughout
its source tree, including lockfile owner names. A fork under `vpsfreecz`
therefore belongs behind the site composition's nested override. For a generic
source pin, regenerate the named input with `nix flake update snajpagent`.
Reconfirm the fork's reachable version base and inherited Nix graph, rebuild
its package and verify the feature revision with the managed integration
scenarios. Keep the master smoke result attributed to `a7c2d628`.

## Verification

- `nix flake check --no-build --no-write-lock-file --print-build-logs`
  passed at the exact package commit, including the example NixOS
  configuration and existing check evaluations.
- At the same commit, `nix build --no-link --no-write-lock-file
  --print-build-logs` passed for `checks.x86_64-linux.generic-source` and
  `checks.x86_64-linux.package-check-separation`.
- Evaluated the current site package using `--no-write-lock-file
  --override-input vpsfree-dev-workspace/dev-workspace` and a snapshot of
  the design base plus the three package files before the final test-only
  locale adjustment. Nix reported only the runtime override and two new nested
  inputs. The site default evaluated as `dev-workspace-0.2.0` with `doCheck`
  false. Comparing `builtins.functionArgs lib.mkPackage` and the
  `services.dev-workspaces` option names with the baseline returned identical
  values.
- The first sandbox build reached install checks. The Vim entry point exited
  under Nix's default non-UTF-8 build locale. The install check now supplies
  a UTF-8 locale from the pinned nixpkgs, scoped to the Vim smoke command.
- `nix build --no-write-lock-file --print-build-logs --out-link <session-root>
  .#snajpagent` built the package on aitherdev in the local Nix store. The build
  used a path snapshot of the design base with the final three package files.
  Its NAR hash is `sha256-QxD8418JzcK/b4txfsYtFwyH5GfMR3kaRwxvtW397IQ=`.
  The install checks passed for the exact version and `vm --help`. A direct
  call to `vm --version` with a clean environment and pinned UTF-8 locale
  returned the same version. The native ELF lacks the upstream updater marker
  and the output contains the manual and license notices.
- Derivation `/nix/store/5qil6l45l828nnsj5c46k06x154f1hh1-snajpagent-0.99.9-a7c2d628.drv`.
  Output `/nix/store/gkwbn187078xh0h0vl3xm3vn2z5l5vr4-snajpagent-0.99.9-a7c2d628`
  has NAR hash `sha256-nIoQWqLTpOzh0fkSMqGsmeZc3XgMIM1kk3Xa6RrUQ2M=`.
  The committed flake resolves to that exact derivation and output with an
  empty build plan. Its `default` derivation has no direct snajpagent input.
  Verified GC root `gcroots/snajpagent-package-a7c2d628-3` on aitherdev.
  Retain this session-owned output through the launch and transport fixture
  composition. Release it once those consumers finish or have a verified
  replacement. The superseded smoke-build root was removed after the exact
  replacement was verified. The pre-existing bootstrap root belongs to the
  separate enrollment and live verification work.

The source slice has no migrations. The eventual launcher must arrange a
UTF-8 locale for native interactive startup. Managed owner and service
lifecycle, authenticated provider behavior and feature-fork verification are
covered by their separate implementation packages.
