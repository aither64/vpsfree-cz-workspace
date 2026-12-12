# Installed real-wrapper liveness: SOURCE_READY

Three application paths are frozen for root takeover:

| Path | Blob | SHA256 |
| --- | --- | --- |
| tests/delivery/packages.nix | 9d3c91ae7494757172531d0fcc1513a10e28188c | d95a5928bc5677006c611b71a246854e395f7b7d1e354a9b726126ba98f7a8cd |
| tests/suite/delivery_installed.nix | de27a237a82611e25671e913cc1594c0e70a89d2 | 652e60ae99728b1ed2660bcf3b9e2621a9395cc57aaf2b35239dea42dd395d2f |
| tests/delivery/installed_driver.rb | cafb61fed5ee7ad5a6e500afd35249527b9b6a01 | b0aa9d2ac586cdac5d74a903cef02e82ffa4ab76eb3c1b2a9ebe877f15983eda |

The package selection imports the ordinary prototype with REAL pkgs, exposes its
executable and retains it in the guest closure. Existing normal/operation CLI,
enabled real nativeCheckInputs, replay substitutions, GPL/notices and all old
24 cases are untouched. Removing only the new blocks equals exact9a preimages.

Two new examples call actual normal/prototype PUBLIC build commands through
their real wrappers, with stdout/stderr merged in the existing owned PTY. A
tiny input-free flake supplies inventory and one unique derivation per product.
The derivation forbids substitutes, prefers local build, records its PID and
waits for a release FILE after emitting its name/token. Only the disposable
guest's LocalStore uses sandbox=false/empty substituters/remote builders. No
wrapper PATH trick, SSH setup, replay-schema or dispatcher change is involved.
The separate guest /tmp gate is accessible to its build user; no host temp root
was created during implementation.

Before release, each test requires frame control sequences, group/node context,
observed-build1/1 and the derivation token, plus live CLI/builder PID/start
identities and absent release/current generation. After explicit release it
requires exact successful exit/no signal and the actual generation's token file.
Failure cleanup releases before joining/cancelling, checks the recorded builder
identity is gone, then removes the gate. Timeouts never count as success. The
new source has not been executed in a guest; actual Nix setup/liveness/cleanup
remain verification gates.

Declared static checks all passed: Nixfmt0/.090s, both producer parses0/.091s,
Ruby driver0/.033s, extracted guest support0/.042s and embedded tiny-flake syntax
with in-memory placeholders0/.094s; scoped working/staged whitespace0. Complete
argv/CWD/environment/status/duration and raw pairs are `installed-liveness-*`.
A rejected patch context before any write is separately qualified; no runtime
failure was relabeled. No old run/main helper or write-tree logger was invoked.

The whole physical index remains exact103441B/SHA256
953dc1603599f4409bcdef26895ea5ca4b6b148e1ac30b9ddd7252dcac4dddd8;
staged diff remains empty. Protected manifests/hashes/product producers stay
exact. Other owners have concurrent core WIP; no global source freeze/census is
claimed. Configuration394/manual testing and SDK9a inputs were not edited.

Final root selection: use the actual reviewed final core revision in the
existing `tui-products-selector.nix` and the installed `delivery_installed`
selection. Its suite now automatically includes the ordinary prototype closure.
Full old719/final/rebuilt selection prospectively requires **26/26, zero skips**,
with the two new names:

- shows the ordinary normal package live build frame before its real Nix builder is released
- shows the ordinary prototype package live build frame before its real Nix builder is released

Root owns staging/hooks/commit, final committed independent review, actual
products and VM run. Earlier24/24 and static syntax do not establish this gate.
All-family production PTYs and downstream pin acceptance remain separate.
Packet `installed-liveness-source-ready.json` SHA256
13b6c9196af5154fa1382625cf6d5ccfe27f82c9a4125bf957f6e3fe186e13e5;
full-index forward/inverse patches are adjacent. NO MIGRATIONS/session OPEN.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
