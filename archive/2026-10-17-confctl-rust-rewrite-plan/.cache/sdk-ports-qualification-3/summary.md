# Qualification3 passed

Head: `09e248e791186b2e8b0123bee5fbb007adcc0261`  
Tree: `c2e974c88d22841bf568cb9d472f90e6a7960d58`

- Default `cargo test --workspace --locked`: **exit0, 618 passed, 0 failed,
  2 ignored**. Nested child summary excluded.
- Public package and Rust alias select the same exact-source derivation;
  actual `doCheck=1`.
- Public release build and ordinary package tests: **exit0, 618 passed,
  0 failed, 2 ignored**. Both previously failing lock/readiness cases passed.
- Built output, ordinary result link and fresh package-binding output match.
- Existing smoke and shellSelection checks: **0**. Smoke checks all5 backend
  executable paths and the3 supported helper help interfaces.
- Both public CLI aliases help: **0**, nonempty output.
- All4 manuals: nonempty uncompressed man8 files with `.TH` headers.
- Both license/notice files nonempty; installed source/oracle/Ruby absence
  check passed. Runtime closure has139 entries and no Ruby/Bundler/Pandoc.
- Final exact HEAD/tree and tracked/index clean guards passed.

Source: `/nix/store/cxv2mmx13hmkszwg5izavay7d5drj5lq-source`  
Public/alias derivation: `/nix/store/x35lcfysqfjzyhidnnf1hyx4ib3jw5ls-confctl-rust-3.0.0.drv`  
Built output: `/nix/store/69z2l727gy57vhxvlg0jhbf6ig0071yc-confctl-rust-3.0.0`

Qualified public executable: `/nix/store/69z2l727gy57vhxvlg0jhbf6ig0071yc-confctl-rust-3.0.0/bin/confctl`  
Alias: `/nix/store/69z2l727gy57vhxvlg0jhbf6ig0071yc-confctl-rust-3.0.0/bin/confctl-rust`

Smoke output: `/nix/store/y5zrwlnjsxjjwij3s2pkbgvg88fkh4jj-confctl-rust-package-smoke`  
Shell selection: `/nix/store/ifngn6vvp2x0fdzfwngprwszfa1n5fym-confctl-rust-shell-selection`

UTC: 2026-10-25T15:14:51Z–15:26:31Z (11m40s).
Sole native61809 terminal0/closed; no active owned workload.
Full command script, per-step commands/stdout/stderr/status, binding and
result link retained here. Qualification1/2 failures preserved unchanged.

Coverage: local native x86_64-linux default/package/installed checks only.
No ARM execution, VM campaign, live API, profile/GC, deployment, default merge,
publication or site change. Root retains acceptance/publication authority.
