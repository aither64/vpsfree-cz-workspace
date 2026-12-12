# Helper delivery assembly

Implementer4 completed the isolated helper assembly for the delivery reset at
`40a5babf91a190ede63c42e331bb68b822e7dab4`. The worktree is clean. No behavior
changes beyond the reviewed imports were needed. The current session matches the thread
binding; both DEV_SESSION variables are absent and the retained member is
Sol/xhigh with workspace-write access. No settings or delegation changes.

## Assembly and compatibility

The new helper integration branch starts from the lead's MAIN snapshot
`5e3b34ab2ac52c11cdb3dd4e8d972005cd617ed5`. The complete published
`delivery-reset-design.md` and active plan were read. The corrected helper
patches applied without conflicts, without importing their obsolete ancestors:

- H1 carrier-env: `ce15a6c40952cee32f80dd23198bd456096af827`.
- H2 auto-rollback only: `cd096bbbd6415d962a3cc053adecb70415b01668`.
- H3 netboot builder: `26d77f9ddb9d01c0d5c70e5d4aed26addee98d48`.
- H4 kexec: `882f547558e067fe3c37a8d732e65295083d4010`, after its six-file
  reviewed manual dependency `12b6c60ab161ddf6687e9c593c97efcf167bb053`.

The manual producer remains imp5-owned and is not included in the 70-path helper
delta. Its required files are `nix/docgen.nix`, `nix/kexec-netboot-man.nix` and
`nix/modules/confctl/kexec-netboot/kexec-netboot.8.md`; the reviewed dependency
also includes its three `tests/docgen` files. Root README changes remain with
imp5; add the `docs/auto-rollback.md` link to its existing rollback feature item.
Preserve public helper names,
module options, caller package sets, the flat autoRollback executable output,
generation/profile/check-file/index/menu contracts and partial effects. Old
generations and Ruby helper sources remain available for rollback. Reverting
software does not undo profile changes, kernel loads or completed cleanup.

The user-approved reset removes raw child environment/order and Bash/header
provenance as delivery prerequisites. Historical failures remain historical;
routine new implementation failures will be diagnosed normally.

## Checks and handoff

Focused tests run with the root-exported declared Go1.26.5 environment.
Existing fake children, loopback fixtures and disposable files
cover sequential effects, check-file states, netboot trees and kexec arguments
without real activation, reboot, kernel loading or store cleanup. Check affected
Nix formatting and normal hooks precede a coherent helper-only commit.
Root owns independent review and later package/platform integration checks.

| Check | Result |
| --- | --- |
| carrier-env tests | Pass, 0.121s |
| auto-rollback tests | Pass, 0.081s |
| build-netboot-server command tests | Pass, 0.015s |
| netboot private tests | Pass, 1.041s |
| kexec-netboot command tests | Pass, 0.129s |
| kexecnetboot private tests | Root ordinary loopback check passes, 0.490s |
| go vet, all six owning packages | Pass |
| gofmt, owning Go paths | Pass |
| nixfmt, eight changed Nix paths | Pass |
| staged whitespace | Pass |

The earlier ambient Go1.26.8 test attempt passed carrier/rollback/netboot but
could not compile kexec because gcc was absent from PATH. The normal Nix shell
attempt also hit sandbox cache/daemon restrictions. These remain diagnostic
failures, not source defects or passed checks. The declared tool export resolves
the compiler without a CGO override; root is handling the separate loopback
sandbox limitation. Root's declared-tool private check passed at native receipt
`e6cff5`, tool duration 1.378306493s. Ordinary Overcommit0.71.0 is present and
hooks remain active.

### Commands and native receipts

All commands below run in `confctl-helper-delivery` after sourcing the tracking
`delivery-tools.env`, with `GOCACHE=/tmp/confctl-helper-delivery-go1265-cache`.

```sh
go test ./cmd/carrier-env ./cmd/auto-rollback ./cmd/build-netboot-server ./internal/netboot ./cmd/kexec-netboot ./internal/kexecnetboot -count=1
go vet ./cmd/carrier-env ./cmd/auto-rollback ./cmd/build-netboot-server ./internal/netboot ./cmd/kexec-netboot ./internal/kexecnetboot
gofmt -l cmd/carrier-env cmd/auto-rollback cmd/build-netboot-server internal/netboot cmd/kexec-netboot internal/kexecnetboot
nixfmt --check nix/helpers/auto-rollback.nix nix/helpers/build-netboot-server.nix nix/helpers/kexec-netboot.nix nix/modules/confctl/carrier/base.nix nix/modules/confctl/carrier/package.nix nix/modules/confctl/carrier/netboot/nixos.nix nix/modules/confctl/kexec-netboot/default.nix nix/flake/mk-confctl-outputs.nix
git diff --cached --check
```

The combined tests' actual native1 (`933be6`) contains five package passes and
the loopback sandbox refusal; it is not relabeled a passing invocation. The root
reran only `go test ./internal/kexecnetboot -count=1`, passing at `e6cff5`.
Vet completed native0 at `e9f69c`; format and whitespace native0 at `f0d37a`.

The first ordinary commit refused an untrusted configuration (`f936c7`). The
unchanged `.overcommit.yml` was read and compared with HEAD, then signed with
the standard installed Overcommit command (`ae7fb2`, native0). The next ordinary
commit passed Nixfmt/pre-commit (`14e89c`) and all commit-msg hooks (`c66ace`,
native0), with two >72-column advisory lines, both within the required 80.
No hook bypass, stash/reset, code correction or missing-stream reconstruction.

The complete helper range is one commit over `5e3b34a`: 70 files, 10600 additions,
66 deletions. It contains no state-schema migration, intermediate helper
iteration, dependency-pin update or unrelated ancestor import. Prior reviewed
helper refs and historical evidence remain unchanged. Independent final review,
installed helper fixtures, actual package/platform compatibility and feature
publication are lead-owned next steps; no long checks were started.

## Current dependencies

Root registered the clean isolated worktree at
`worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-helper-delivery`,
branch `2026-10-09-evaluate-confctl-rewrite-language-helper-delivery`.
All retained helper worktrees inspected were clean and remain untouched.
Ordinary `dev-session worktree add --help` failed before creation because
the sandbox cannot open the runtime's transition lock outside writable roots.
Lead performed ordinary registration after signing the normal Overcommit
configuration. No lock bypass or unrelated worktree change was attempted.

Session remains open. No default-branch integration or production action.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
