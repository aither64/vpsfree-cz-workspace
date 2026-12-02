# Aitherdev reliability candidate readiness

**Site app built; host candidate evaluated, not built or activated.** Exact pin pair: workspace `124ae4689b600c394e4d5d8847a8f102e1cb99a3`, configuration `d83c535dc0b5b7f4f7fa6a969e271296d1348013`, approved runtime `16827c673cc125aec120e5787bade996ee545cc6`. Both feature checkouts remain clean. The newer standalone sensitive-creation change is not included. No test or cross-workspace checker rerun, host or profile switch, claim, login, restart, source edits or default-branch changes.

## Application: built from the exact site composition

Workspace Git is clean. Nix labels the sparse checkout `124ae4689…-dirty` because it omits `work/` and `archive/`. `git ls-files -t` showed no other skip-worktree paths, and a fresh `git archive HEAD` excluding exactly those two directories hashed byte-for-byte like Nix input `/nix/store/kzivdcnvbbm20z8a9vgjr8rpbsqsvqxp-source`: `sha256-ejBxFWG6yDt3gsVv2EdXm5KnM7zcO0IW9JdwfJlGAi8=`. The dry-run of this exact workspace default identified `/nix/store/bs6y0hlas1r7b4igbl0vhnk7dch8lzcp-dev-workspace-0.2.0.drv`; no other site default was selected.

```sh
nix build --out-link /tmp/reliability-readiness-16827c67.WLIPhp/site-package \
  --print-out-paths --print-build-logs --option fallback false \
  --option max-jobs 3 --option builders '' \
  '/nix/store/bs6y0hlas1r7b4igbl0vhnk7dch8lzcp-dev-workspace-0.2.0.drv^out'
```

Exit 0, output `/nix/store/zsmj4pwamvj8lry0ikgi0c0lkwg0qp58-dev-workspace-0.2.0`. Private out-link above retains the package until lead hands off or retires this candidate; no shared `result` link. Standalone Luna/low `01a208cc-7e4e-7b03-b089-ab72d93d5888` declined to run (no build record); parent fallback joined. A redundant pre-build 12s derivation lookup timed out without starting a build; the exact already-resolved dry-run derivation was realized only once with a 285s cap.

Compared to selected profile `/nix/store/k3g7s8zn23q514z6z0qc42gb74808d9s-dev-workspace-0.2.0`: identical Pi H0/worker metadata, provider/model catalogs, team and coordination/claim contracts. Exact worker `/nix/store/2az8zv6h71kkfbw3hccbx7lrivncql7n-dev-workspace-pi-worker`, Node `/nix/store/gf597zf0ysgbngwb92baxgxjd02px6jh-nodejs-22.23.2`, upstream `/nix/store/9hf2a7rz231w2pn50s4jlmrgs4007xc5-pi-1.5.2`, and bundled Codex `/nix/store/2rqwqchjlv6l2nw5l491pkhvrsijn50c-codex-package-0.165.0` are unchanged. This does not prove live Codex launch equivalence or admission.

## Host: effective artifacts differ

From the exact configuration checkout, one bounded conventional no-build evaluation:

```sh
nix eval --no-write-lock-file --no-update-lock-file --option max-jobs 0 \
  --option builders '' --raw \
  '.#confctl.toplevel."m_cz_vpsfree_machines_aitherdev_0b1e0938".drvPath'
```

Exit 0 (~69 s; 220s bound; standalone Luna/low `01a208c7-dbd8-79f3-9d2b-7e6b2541a97f`). It copied four source substitutes without a build. Toplevel drv `/nix/store/3hxvawdwiy27h68hqvxly0fmas7lnp8m-nixos-system-aitherdev-26.05.20261121.94c3211.drv`, predicted output `/nix/store/jgymigcv9kvqxs1rc9yrrm961p76m0jq-nixos-system-aitherdev-26.05.20261121.94c3211`; currently active `/nix/store/c77zq8lh6fcaaq03fcv8h1i5d4xijzic-nixos-system-aitherdev-26.05.20261113.f1e5c35`.

| Artifact | Active store identity | Evaluated candidate store identity (not realized here) |
| --- | --- | --- |
| Root-owned Pi host helper/entry | `rpdz9nmxycawnarwzg1mcfp9zaf5icdh-workspace-pi-host` | `xhc71rg58zl44927y9j43s2l23f1r606-workspace-pi-host` |
| Pi unit template | `1yf232w0f7d4f1gya6mbxx9znp3y20vc-unit-workspace-pi-session-.service` | `8q48nsnsf05ps2k23n6j4kfl90k8h789-unit-workspace-pi-session-.service` |
| Site portal Pi drop-in | `md2fawccya7hna54i5br021fbnlqmdx3-unit-workspace-portal-vpsfree-cz.service` | `br5i21gaprqanx42ng5c99180d34ng9g-unit-workspace-portal-vpsfree-cz.service` |

Sudoers derivations also differ. These are exact closure identities, not proof of changed Pi semantics; the reliability source did not change helper/unit/worker code. The host build plan also assembles a host Codex 0.170.0 package whereas `/run/current-system/sw/bin/codex` points to 0.169.0. Do not infer native daemon identity or authorize that drift from the source-only shim comparison. The exact-ref operations guide `docs/operations/pi-runtime-aitherdev.md` prescribes matching dry activation and system switch before the profile, with no stated equivalent-artifact exception. This target is not equivalent anyway.

The exact scoped host dry-run (`nix build --dry-run --no-link <host-drv>^out`) estimated 328 derivations and 345 substitutions (273.4 MiB download, 2.7 GiB unpacked). Kernel 6.18.64 is planned as a substitution, with initrd/module assembly, not local kernel compilation. The preparatory offline no-build `nix develop … -c confctl help build` found the previously warmed shell GC'd and failed before confctl (raw bootstrapping dependencies without cache substitution and `max-jobs=0`). No host candidate build started. Shortest approved continuation: account for broader host/native drift first, then warm the declared shell with configured substituters and run one bounded watched `confctl build cz.vpsfree/machines/aitherdev` for exact `d83c535d…`; stop on unexpected kernel compilation. Compare realized outpath to the evaluated one above. Under separate authorization and the exact machine claim, verify dry-activation diff, sudo rule order, native launch/compatibility, and recovery boundaries before system switch and ordinary exact workspace-profile switch. Keep old failed-unit latch disposition and Pi canary authorization separate.
