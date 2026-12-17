# Verify a confctl generation input GC root

A successful `confctl build` creates two links for each flake input in its
local generation. The registry link under
`/nix/var/nix/gcroots/per-user/<user>/confctl-<hash>/` points to the
`<role>.input` link in `.confctl/generations/<host>/<generation>/`. The
second link points to the input's store path.

`nix-store --query --roots` reported the generation link as the root. A
check that searched for the registry link in that output returned a false
failure after the build had already completed. Check the registry link
separately, then match the generation link in the roots listing. Use the
exact generation and its recorded input path.

```sh
test "$(readlink -- "$registry_link")" = "$generation_link" &&
test "$(readlink -f -- "$generation_link")" = "$input_path" &&
nix-store --query --roots "$input_path" |
  grep -Fx -- "$generation_link -> $input_path"
```

This read-only check confirmed both links for all four input roles in the
Aitherdev acceptance build. The candidate and rollback outputs remained
rooted. No rebuild or root repair was required.

[Initiative](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-snajpagent-portal-integration/)
