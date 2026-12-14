# Disabled site selections for runtime ca0ef3d2

Both local worktrees are clean on `2026-12-11-snajpagent-portal-integration`.
Fresh SSH checks confirmed the feature leases and defaults before and after
preparation. Generic runtime `ca0ef3d228918cbc6c74fde8730fabee8acca4cc` was
verified on `2026-12-11-snajpagent-portal-integration-managed`, based on
`afbdcbe46d9246ea16ace99ab5ca1b2f739e1e4b`.

| Repository | SSH master | SSH and prior local feature head | Prepared local head | Tree |
|---|---|---|---|---|
| `workspace` | `c88847dbaa06dfc8ebeba45c7da328698a87d201` | `0a78e1bbfa67be753112c84f838ee855b1b708c2` | `593ffd6b876526ceeaae845b1ef58dad1aae0133` | `6a19c4601982fd49f74ccfa831508306d22a1f15` |
| `vpsfree-cz-configuration` | `da9795ae79a9d664ef4084c8253a990b8adcbf60` | `50e8a31eec2889f6da4dc396442c265bc96d02d0` | `704b1aa9e4c658f4fbce65badfef10bb39060e54` | `6ba55534f933a4c6964dd6397eb3fe87432b92bc` |

The lead owns both SSH lease pushes. The worktrees are under
`worktrees/2026-12-11-snajpagent-portal-integration/`. Recovery refs are
under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, with
`workspace-` or `configuration-` followed by `before-ca0ef3d2-local`,
`before-ca0ef3d2-published` or `ca0ef3d2-publication-source`. Earlier refs,
site and rollback roots, and Confctl generations are retained. The shared
workspace master stayed at its local tracking head `728b0f28a30a27501a4ebf3a34c116555037311d`.

## Complete feature series

| Repository | Commit | Content |
|---|---|---|
| Workspace | `e446d428d82a2638993ab51a1fe37511b2c41ede` | Scoped `nix flake update vpsfree-dev-workspace/dev-workspace` and the existing qualified native override and marker |
| Workspace | `593ffd6b876526ceeaae845b1ef58dad1aae0133` | Reviewed deployment checker and focused Ruby cases, byte-identical to the previous tip |
| Configuration | `d94ccb4d19e39a8d2a596e497eec4ed0ed9fc1f1` | Reviewed site declaration and operations guide |
| Configuration | `866fa7534ac8d8b2c0ae432fe5d89d9984269241` | One generated `confctl inputs channel set --commit dev-workspace devWorkspace ca0ef3d228918cbc6c74fde8730fabee8acca4cc` commit with its original message |
| Configuration | `704b1aa9e4c658f4fbce65badfef10bb39060e54` | Reviewed disabled host declaration and guide navigation |

Each series has one effective portal selection. Full diffs reconstructed the
final trees from the freshly fetched defaults. Configuration host files,
operator guide `docs/operations/snajpagent-runtime-aitherdev.md`, and MkDocs
navigation match the old feature tip byte for byte. The guide still points
operators to selected `docs/snajpagent-runtime-host.md` for first use and
recovery. No new public prose, site migration, or schema conversion. The
pre-existing Codex migration 0010 and runtime recovery rules keep their
original provenance.

## Exact selection and checks

Both locks resolve `ca0ef3d2` to
`sha256-cOR0JXV0nbSnrIy53ygDJE64N28PyZw5ywkooOddnJE=` and shared client
`2281f31582aebbf5d142e75d20457cee855b3293`. The comparisons preserved
all unrelated semantic paths, follows, and node sharing. Workspace keeps
extension `eabf68d8`, its existing Pi graph, and its Team source. The workspace
app selects qualified `a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc` in the
managed-session test and marker. The disabled host input retains stock
`a7c2d628`. Both select the exact previously attested native Codex 0.177.3
`/nix/store/6xl72hnfwrjs0q8gpsilqxd94i2rb4vh-codex-0.177.3.drv` and
`/nix/store/0riicvdnsyiz9rv24ghncql5h37m2x7p-codex-0.177.3`. The 0177 model
catalog hash passed. The retained 18-path signature proof applies to those
exact Codex inputs. It does not certify these newly evaluated outputs.

| Selection | Derivation | Expected output |
|---|---|---|
| Workspace `#default` | `/nix/store/2sxdagv2n3sypq5qc30sck534m3aww6y-dev-workspace-0.2.0.drv` | `/nix/store/b1fma2a9v0hp5pr5pqmqbxn3xaddljjg-dev-workspace-0.2.0` |
| Disabled Aitherdev only | `/nix/store/w5rsbvj8s6k80cdhpyji9888b49p88bw-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `/nix/store/fwixpv6vr11jdx4wpbr5sgzpl616izsp-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Automatic rollback | Existing helper | `/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

The app's evaluated Team catalog is byte-identical in its selection metadata
to the earlier package. It retains schema 6, Luna 6, Sol 6.2, Astra 6.3, the
`delegated` default, nine native child threads, and digest
`150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a`.
Aitherdev evaluates with owner `aither` at UID 1000, runtime disabled, and no
managed grants, authority JSON, helper sudo policy, or worker unit. The app
is selected by the user profile. The Aitherdev plan retains the previous
stable nixpkgs, Home Manager `3be7d9ff` and system llm-agents input paths. The
latest configuration default also carries staging nixpkgs 26.11, vpsAdmin
`a2c7a56f`, staging vpsAdminOS `4150aa5a`, and updated porting guidance.
Those default changes stay in both the branch history and graph.

Deployment checker, six Ruby cases with 25 assertions, Nix parsing, graph
comparison, guide navigation, full-tree reconstruction, and zero-job selection
passed. Configuration Overcommit passed with its ordinary width advisories
on the unamended generated message. Both portal comparison captures reported
the exact bases and heads. Evidence is in `/tmp/s5-site-ca0ef3d2.uomhnVkS/`.
The prior [installed first-hop evidence](gcroots/site-acceptance-52902b6.aL75QgGz/selection-evidence.md)
stays scoped to its exact package. No realization, system or profile switch,
deployment, default integration or push occurred in this package.

[Initiative](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-snajpagent-portal-integration/)
