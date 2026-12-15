# Staging eBPF exporter zlib warning

## Affected review correction

Reviewer0 found that the first OS guide example stopped at an inherited
bare-host firewall warning. Owner1 revised the routine example to cover
the buildable host and both stable templates. A separate required strict
bare check covers ports affecting host defaults or modules and records
the existing TCP 22/stateless firewall warning as a failed check.
Owner1's exact routine test passed on all three outputs, and the bare
check reproduced the inherited warning. [Guide proof](port-warning-check.md#os-guide-review-correction)

The updated OS feature range is
`e1ef62c3c9bdf27148125f480481d7f3654c042f..4150aa5a9d529d190cbd6780fd080666b4f35110`,
tree `e3a8b6a67906531838263ca89490124b1ea4cc55`. The first owner is the
published guide `2f293263d3a9d7b20e54f7e5755016e87f644229`. The second is
a byte-identical replay of the exporter fix. Range-diff marks the
exporter commit equivalent. Against prior complete OS `44ab583e`, only
`PORTING.md` differs. OS defaults, Nixpkgs locks, package sources and
firewall behavior are unchanged. Normal hooks, Nixfmt and range diff
checks were retained. No migrations. Canonical SSH verified the exact
feature push with a lease on `44ab583e`, and staging remains `e1ef62c3`.

The updated CONFIG range is
`217342a677b49794d914f5a778028bf51292d790..da9795ae79a9d664ef4084c8253a990b8adcbf60`,
tree `c1cee4a89a1a89e3c524c13f7fd4cd0dd39fdcff`. The original CONFIG guide
`c9c4fbcf7eaf2c670080b1e753d10d1c11f46c71` is unchanged. The regenerated
second owner sets both staging OS roles to `4150aa5a`, with NAR
`sha256-7ujRZATvsYlyZyBT9f+wiOERdZzpCrfjjYqgc9fbpFs=`.
Full semantic lock equality holds against the base and prior candidate
outside those two locked tuples. All host, guest, provider, production
and follows selections are identical. Normal hooks passed with the
generated message's width advisories. Two commits, two paths, no migrations.

The previous heads are retained under the session backup refs
`staging-zlib-44ab583e` and `staging-zlib-6e722ea1`.
The original strict fixture proof is preserved under
`.gems/staging-libz-fix/6e722ea1-review/`.

Canonical SSH verified CONFIG feature `da9795ae` after the exact
lease on `6e722ea1`, with master still at `217342a6`. Both updated
comparisons are captured in the portal. Reviewer0 received the final
ranges and strict result. Lead report delivery remained unconfirmed
after same-ID retry (`f5382d20-59b2-4c33-8622-fbacac446232`).

The new CONFIG head passed strict, uncached evaluation of both node
systems and both rollback selections, with empty stderr. The exact
exporter, rollback, kernel, built-in ZFS and selected livepatch
derivations match the original baseline and the previous candidate.
Each system has the same 17-name replacement set as the previous
candidate, consisting of revision-dependent metadata and wrappers.

| Node | Final system derivation | Final system output |
| --- | --- | --- |
| node1 | `d7rmwz10prv4xlp3pjln05ij967v330s` | `3xpnah904msaiq7882rra9sv1w3xw63q` |
| node2 | `xc3b8rshqjh9pmjikc4j58fd8kvsmbxj` | `wjbf7z518mjzxkibf2gjrghlbx4ybs4x` |

The lead owns the post-review build. Run the existing fixture with
the new immutable head from `configuration-zlib-exporter`:

```sh
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-01-vpsadminos-nixpkgs-2611/.gems/staging-libz-fix/build-final.sh da9795ae79a9d664ef4084c8253a990b8adcbf60
```

[Updated OS comparison](https://github.com/vpsfreecz/vpsadminos/compare/e1ef62c3c9bdf27148125f480481d7f3654c042f...4150aa5a9d529d190cbd6780fd080666b4f35110)
· [Updated CONFIG comparison](https://github.com/vpsfreecz/vpsfree-cz-configuration/compare/217342a677b49794d914f5a778028bf51292d790...da9795ae79a9d664ef4084c8253a990b8adcbf60)

## Original package and baseline evidence

Canonical baselines verified over SSH are vpsAdminOS staging
`e1ef62c3c9bdf27148125f480481d7f3654c042f` and CZ CONFIG master
`217342a677b49794d914f5a778028bf51292d790`.

The exact existing two-node fixture evaluates both system and rollback
attributes. Its normal baseline log emits two `libz` warnings and no other
evaluation warnings. Rerunning the baseline with `abort-on-warn=true`
exits 1 and traces through `runit.services.prometheus-ebpf-exporter.run`,
its package, and `buildInputs`. Both nodes enable the exporter through
CONFIG `modules/system/monitoring.nix`; the OS exporter module defaults
to `pkgs.prometheus-ebpf-exporter`. The overlay's `callPackage` supplies
the `libz` argument from the selected Nixpkgs package set.
Nixpkgs `66c57d83` maps this alias to `zlib` while warning.
The local package has the only direct `libz` selection in OS Nix source.

On worktree `vpsadminos-zlib-exporter`, source commit
`6417bb77d3a65781a4b515dd0cb3611685fab953` (tree
`e52be67dab2176b261971f4f317d63c6ef82a133`) changes the function argument
and build input to `zlib`. One file, no migrations. Nixfmt, parse, diff
check and normal commit hooks passed. All package, OS and CONFIG pins
remain as before in the OS code commit. Worktree `configuration-zlib-exporter`
is reserved for the downstream lock. Owner1 owns the porting procedures.

The direct exporter compared equal before and after under both site
Nixpkgs `66c57d83` and standalone Nixpkgs `ff8c1669`. The two baseline
evaluations emit the alias warning. The combined fixed evaluation with
`abort-on-warn=true` exits 0 with empty stderr. Both select exact exporter
`/nix/store/8hwiab5pwx3rvnapm2rpkkx323ihxsr8-prometheus-ebpf-exporter-2.5.1-vpsadminos.drv`,
output `/nix/store/k3ix0bgfbs898978xdx7b4q30h72cqb1-prometheus-ebpf-exporter-2.5.1-vpsadminos`,
and `/nix/store/4hdxddf52ip3mzb49bn8isqysda26vy3-zlib-1.4.drv`. Their
ordered build inputs are identical. Raw checks are in
`.gems/staging-libz-fix/`.

The OS range for review is
`e1ef62c3c9bdf27148125f480481d7f3654c042f..44ab583eb43daf223aac17f1767cf285a9e31bc6`,
tree `82ab3dbb6b406553bc3c6f960e830239d674a155`. Owner1's warning-free
porting instructions in `PORTING.md` are first as
`be848ed78d3d547aabd5fbe8d60c8733aa770399`, followed by the byte-identical
package change. The original source candidate is retained in backup
`refs/session-backups/2026-12-01-vpsadminos-nixpkgs-2611/staging-zlib-6417bb77`.
There are two commits and two changed paths, no migrations. No source
or input changes outside the one exporter recipe and instructions.
The downstream grouped pin will select this exact combined OS head.

Owner1 checked the documented standalone OS attributes and the real
Prague proxy system and rollback with strict evaluation. The standalone
`os-eval` check reports a separate pre-existing firewall warning and is
outside the narrow exporter change. The bare defaults enable SSH and its
firewall option, then vpsAdminOS warns that stateless iptables ignores
the resulting port 22 allowance. Owner1 reproduced it on the pre-port
26.05 source and confirmed the other documented standalone outputs
pass. [Firewall receipt](port-warning-check.md#standalone-firewall-warning)

## Final CONFIG composition

The complete CONFIG range is
`217342a677b49794d914f5a778028bf51292d790..6e722ea19145a6d50b7f1eb4d864d9aa94a5973b`
(tree `81481c4506d7d63359ebe33b878862a5a3b9b4a9`). Owner1's
`c9c4fbcf7eaf2c670080b1e753d10d1c11f46c71` documents strict evaluation.
The generated second commit sets both `staging/vpsadminos` and
`os-staging/vpsadminos` to exact combined OS `44ab583e`
(NAR `sha256-8j8eB2Zglv06eZTanFDU4F28P+m/wtKoV6hgYnolJaE=`).
Complete semantic lock comparison proves equality outside those two
locked tuples. Host, guest, provider, production and follows selections
are unchanged. Normal hooks passed with the generated subject and body
width advisories. Two commits, two paths, no migrations or obsolete pin
stream.

Both features are published over canonical SSH and verified at these
exact heads. The doc commits retain their published SHAs. The OS portal
comparison is captured. CONFIG portal capture was blocked by the shared
session lock. Implementer1 received the candidate. Lead report delivery
remained unconfirmed after retry (`8dd4b79f-b23e-49f4-a73a-d8667c89e053`).
Neither default was changed by this package.

The final four fixture attributes passed strict evaluation with
`--impure --show-trace --option eval-cache false --option abort-on-warn true`
and empty stderr. The exact baseline was reinstantiated and matched the
previous receipt. It emitted two alias warnings and no others. Both
original and final systems include the identical exporter derivation,
kernel `8amzwnc6…`, built-in ZFS `n45xfhsw…`, and the same selected
livepatch artifact derivations. The shared rollback remains `p44fvwg9…`.
Each node has 17 removed and 17 added derivations in the full requisite
set, with matched names for version/configuration metadata and the
dependent init, service and system wrappers. The `os-version` output
carries the new OS revision. Both systems use disposable initrd keys.

| Node | Previous system derivation | Final system derivation | Final system output |
| --- | --- | --- | --- |
| node1 | `xfsc9bpi…` | `xw2gbm53…` | `vmmhrpdd…` |
| node2 | `0dz0hzay…` | `vcaiz0h0…` | `1p3dd8xl…` |

The post-review build uses the same disposable initrd key fixture and
all four immutable public attributes, with no jobs or cores overrides.
From the `configuration-zlib-exporter` worktree, the exact argv is:

```sh
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-12-01-vpsadminos-nixpkgs-2611/.gems/staging-libz-fix/build-final.sh 6e722ea19145a6d50b7f1eb4d864d9aa94a5973b
```

[Exact OS comparison](https://github.com/vpsfreecz/vpsadminos/compare/e1ef62c3c9bdf27148125f480481d7f3654c042f...44ab583eb43daf223aac17f1767cf285a9e31bc6)
· [Exact CONFIG comparison](https://github.com/vpsfreecz/vpsfree-cz-configuration/compare/217342a677b49794d914f5a778028bf51292d790...6e722ea19145a6d50b7f1eb4d864d9aa94a5973b)
· [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
