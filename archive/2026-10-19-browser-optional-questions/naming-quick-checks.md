# Naming follow-up quick checks

- codex-web focused explicit provider, rejected echo, invalid provider and early
  completion tests passed (0.107s). New native regression compiled; intentionally
  not executed before final review.
- Runtime internal/web naming adapter, provider/default selection changes,
  unconfigured/deleted-catalog behavior and accepted-provider forwarding passed.
- Runtime cmd/workspace-portal naming lifetime tests and focused internal/web
  tests passed after making the generic fixture independent of the installed
  host provider catalog (0.429s and 1.125s). The initial fixture failure was
  invalid workspace provider state identity from the installed catalog; no
  production behavior or provider settings were changed to accommodate it.
- Runtime module and flake pin agree at helper f3633de; repository Go sums tidied.
  Vendor tree hash is sha256-a6sRiIcScpiPyigFwtgde+P3IQGaWoToOopHtjZAw+M=.
- Matching workspace/configuration deployment contract passed at runtime4df1052.
- All intended sources committed and worktrees clean. No declared hook framework
  in helper/runtime/workspace. Configuration's installed Overcommit Nixfmt and
  commit-message hooks passed; generated changelog width warnings preserved.

Full exact final ranges and diffs are in naming-final-inventory.json and
naming-<project>-final.diff. Native/package checks follow independent review.
