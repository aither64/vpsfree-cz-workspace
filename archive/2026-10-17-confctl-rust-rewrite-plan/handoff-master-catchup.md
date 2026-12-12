# Master catch-up and Ruby-free ordinary tooling

Implemented, independently reviewed, qualified and published for user testing.
Ready, awaiting merge approval. Session remains active/open; defaults and deployed
hosts are unchanged.

## Published pair

| Repository | Feature head | Reviewed base | Tree |
| --- | --- | --- | --- |
| confctl | ae78121e99e3e7fec97a8da256ffab3eb86c41a4 | ff5e017780a35fb97b549db2a51b570193867c3b | 9d36a6ff8b8924a45a1fdc3d18f484be84557ead |
| vpsfree-cz-configuration | e0dc2798fe8f62932a09f76525d334594cb95de4 | 5c67e6a010462a850fb6258c486eeef4490c27d5 | bcdbca4cde64f0879f979e6b16ded6716300ebc4 |

Product branch is `2026-10-17-confctl-rust-rewrite-plan-product`, worktree
`worktrees/2026-10-17-confctl-rust-rewrite-plan/confctl-product`, attached to the
canonical `repos/confctl.git` repository and registered in the portal.
Site branch is the session slug in its existing vpsfree-cz-configuration worktree.
The older confctl checkout is historical. The earlier standalone
confctl-product-independent clone was a layout mistake; it is retained unchanged
only as prior verification/recovery evidence and is not the working checkout.
The canonical checkout and live portal were corrected on2026-11-16 at the same
reviewed ae781 commit/tree, with old heads preserved and no source change.
Site lock blob is
`1bdddd90fda9251d5c8d260868dda3e8677c7008`.

## Delivered

- Rebased67 original units onto current master, preserved authors/dates/messages,
  and folded the missing guarded selected-input message behavior into its owner.
  Final product history contains70 coherent units.
- Retired ordinary Ruby replay/application archives, drivers and obsolete hook.
  All418 JSON observations/provenance, requested VM framework/DSL/extensions and
  two active mixed-helper fixtures remain unchanged.
- Confctl's ordinary tools/CI/exported minimal shell are Ruby-free. Bash hooks
  replace Overcommit and share tracked-Nix formatting with hosted x86 CI.
  Configuration-owned Ruby tools compose locally before the new provider pin.
- Preserved Rust/default/native/cache workflows and daily06:45UTC input/cache
  refresh. Scheduling becomes active after separately approved default integration.
- Updated rustix1.1.6, tokio1.54.1, nix0.32.0, vpsadmin-client0.2.0 and exact
  async-compression0.4.52. Rust1.95, exact reqwest0.13.5 and manual codecs remain.
- Site retains all101 inherited master commits,18 unrelated input graphs and its
  new tool lock. Exactly two source commits plus ONE generated final provider pin.

## Verification and artifacts

[Product review](review-master-catchup.md) and [paired site review](review-site-master-catchup.md):
no findings, complete70/complete3 history and update streams accepted, EMPTY DB
migrations, documentation/recovery preserved. Quick182 Rust +30 Python checks
passed after a fixture-only correction; the original failed batch remains.

Exact-head [Rust43765654595](https://github.com/vpsfreecz/confctl/actions/runs/43765654595)
and [cache43765654721](https://github.com/vpsfreecz/confctl/actions/runs/43765654721),
attempt1, succeeded. Default678pass/two existing ignored; native x86/ARM runtime,
aliases, shell selection, manuals/licenses/closures pass. Closures exclude Ruby/
Bundler/Pandoc. Cache strict trust/auth, upload/profile/public signature/SSH cleanup
pass. Feature VM workflow skipped; no VM pass is claimed.

| x86 role | Exact store path |
| --- | --- |
| Source | /nix/store/ks6am4k9y4d9jiwxicbwyvyr3l9bdvwj-source |
| Runtime derivation | /nix/store/5g7fb9yf89w1mrzzqpkfpnj8d3vag8rn-confctl-rust-3.0.0.drv |
| Qualification derivation | /nix/store/dy9v2870223a44why54k2m9d4n0l5yr6-confctl-rust-3.0.0.drv |
| Public output | /nix/store/vc1r7f6mid1jd7pgxsjmq7w70g0h8s1w-confctl-rust-3.0.0 |

ARM uses the same source, runtime
`/nix/store/g3m1iplnsyv7klklcfnjj2y4jq5zrq6n-confctl-rust-3.0.0.drv`, qualification
`/nix/store/xkcng5jd86wrjwvh5x3z66m7ydjpix2y-confctl-rust-3.0.0.drv`, output
`/nix/store/l9nvd26f1jba5khmbmf63nnx2pbm3czh-confctl-rust-3.0.0`.
No ARM/helper substitution claim. Public provider stable1f607aa remains independent
of actual sitepkgsf1e5c356.

ONE fresh-store check passed24s/all10stages0: exact public path/deriver/signature/
remote crypto, copy into initially nonexistent private root, recursive destination
CONTENT+signatures.142paths/530453184 NARbytes, no build/eval/fallback/trust change.
Probe `/var/tmp/confctl-cache-ae781-implementer0.l9imlp_e`; summary SHA256
`826bc9a891efa8852c25349772005633c61696b29a3309570b6c89b173fe05a7`.

Guarded site metadata selects exactks6/5g7/vc1, aliases/PATH/MANPATH/typedsettings
and localRuby3.4.11/OpenSSL3.6.5/Bundix2.5.2/audit0.9.2, with inherited Bundlerbeta3.
Source/index/refs immutable. Metadata did not execute selected Ruby or shell/gem
bootstrap; hooks used existingRuby3.4.9 with new locked hooks. No site build,
refresh, VM/deployment, live API/TLS-proxy or wider codec-policy claim.

Publication receipts `.cache/publication-master-catchup-1/` and
`.cache/site-master-catchup-publication-1/` prove explicit old-head leases,
unchanged defaults/other refs and clean final sources. One site exact-head CI query
returned[]; no site CI pass inferred. All owned native handles closed. Supported
old64b7/sitefe928,01e538/1584 and older recovery refs retain their exact identities.

## Next use

Re-enter `nix develop` in the existing site feature worktree to select the updated
CLI/manuals. Shell/bootstrap execution remains the next operator interaction.
Follow the existing site migration guide for staged source, one-writer and typed
feature behavior. Rollback restores the matching old shell/provider/settings/
scripts and helper-wrapper/JSON where applicable; software rollback does not undo
prior file/profile/store/host effects. Default integration requires explicit
approval for each repository/target. No merge/deployment/lifecycle/cleanup occurred.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-17-confctl-rust-rewrite-plan/
