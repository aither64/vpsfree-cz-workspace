# P10: retain numtide packaging for Codex 0.172.0

Read-only assessment on 2026-11-24. No exact numtide 0.172.0 recipe was found in the bounded official metadata checks. A declarative Codex-only override is supported by the recipe interface; its 0.172.0 values and source compatibility remain unverified. No override was edited or evaluated.

## Bound source and scope

- Verified session `2026-11-08-codex-version-update`; both session environment variables absent, matching the trusted thread binding. Live member settings: implementer1, Sol/xhigh/workspace_write; execution access full_access.
- Clean `dev-workspace-unpatched` HEAD `e61d3b7e59f07f89df50d23e23d7800d4b13cabf`, tree `03db983134bca5721f718f1abd3e6e8e9d65b9e2`.
- Its `flake.nix`/`flake.lock` select `numtide/llm-agents.nix` revision `91ff550fe42d4dd51dcf8b6bad87a0134fe7f314`, narHash `sha256-JxeqQKUhBn5kj6xfE4nIrxw/q3jFJyT+TKc8mLsnuhc=`. Architect's settled current-package assessment: Codex 0.165.0 and retained packaging fixes.
- Existing selection is `llm-agents.packages.${pkgs.system}.codex` passed through `nix/codex-package.nix` (`mkCodexPackage`), then into `mkPackage`. Retain both numtide packaging and this assembly contract. Removing either was not assessed or authorized.

## Immutable upstream boundary

Official main resolved to [`d70dfebdbd4616aa852fdb47c16588ec1ba8fc6f`](https://github.com/numtide/llm-agents.nix/commit/d70dfebdbd4616aa852fdb47c16588ec1ba8fc6f), tree `8e8b31f98c552a32cf1d3b79b590a79745908e6f`, commit time 2026-11-24 15:32:10Z. Its `packages/codex/hashes.json` declares **0.171.0**. Last version-changing commit is `be12d0c571232686627f1e0cd636fa7d4a45b351` (0.170.0 to 0.171.0).

The scoped `refs/heads/update/codex` resolved to `4bad397c002213c5aef713d061b56ec34688b7fe`, also 0.171.0. Official issue/PR search `repo:numtide/llm-agents.nix 0.172.0 codex` returned zero results. This establishes the checked main/update-ref boundary, not universal absence from every ref. Search stopped here as directed by lead.

Exact raw-file SHA-256 values at main revision above (hashes of file bytes, not Nix NAR hashes):

| Path | Bytes | SHA-256 |
| --- | ---: | --- |
| `packages/codex/package.nix` | 7187 | `c484a8a24cee1a0590a6a5fb91d1107a8fb64fdff1ea7045382fc879d6d35ad2` |
| `packages/codex/hashes.json` | 861 | `6cb5389ebd4847188869ec0617ed1bc3f1717b4744062add1ff0cb576bb9dfae` |
| `packages/codex/daemon-nix-store.patch` | 3092 | `5956d86812387d67a377a853e1939f90f4fdf886440ed80b2326e43c99d4cc1a` |
| `lib/build-rust-package-cached.nix` | 4333 | `eec04e720635b382ccd75c5176b35df9c1a59064444619013e7767150396c146` |
| `lib/rusty-v8.nix` | 998 | `00b3df5137d61dabef183b6679b4da29ad379dc37858dd08670add8c61c1cb2f` |
| `flake.nix` | 8794 | `437d52a7361a63bf07bbfcc56823089368a0748db93c7396152db03814939693` |
| `flake.lock` | 2812 | `35e58d8392332dd7ee1e73f2f67ec91f84bd4ce14a114dd0f6ac279b44ef7727` |

Raw files are accessible under `https://raw.githubusercontent.com/numtide/llm-agents.nix/d70dfebdbd4616aa852fdb47c16588ec1ba8fc6f/<path>`.

Declared **0.171.0 reference values only**, not candidates for reuse without equality proof:

- Source tag `openai/codex` `rust-v0.171.0`, recursive source hash `sha256-Q0fxlAU4oJZOHJtsVVaJJ28XuupzpCYGO4IKn9TAwl0=`.
- Main's cargoHash `sha256-OdT9VwYJykOzFMbYdgbNt5ZU5v50m/KKxQxxfgkW32U=`.
- V8 152.2.0, profile `ptrcomp_sandbox_release`, base URL `https://github.com/openai/codex/releases/download/rusty-v8-v152.2.0`.
- x86_64-linux V8 archive hash `sha256-s7SQ8qqAntp/ascn+FH7AM6DVb5ygnV3z6rCjHE3280=`; matching source-binding hash `sha256-Pk1f7Nvg+YpgF+adfKglGad/sDLF615M2+zdPi7FGdU=`.

These are upstream declarations; no source archive, vendor output or binary artifact was acquired or verified by P10.

## Active patch and packaging purposes

Main recipe's only unconditional source patch is `daemon-nix-store.patch`, touching only `app-server-daemon/src/prepare_install.rs`. It selects `@out@/libexec/codex` in the immutable store, avoids copying the package into home, avoids upstream release-updater replacement (`stable = false`), removes a stale/different store selection when safe to select this package, and attempts a best-effort Nix GC-root registration. It does not patch provider routing, TUI behavior or settings policy. These are packaging behavior changes, which the user explicitly retained.

`webpki-bump.patch` is gated by `versionOlder version "0.164.0"`; it is inactive for both 0.171.0 and requested 0.172.0. Remaining substitutions raise a compile recursion limit when missing, remove ThinLTO/codegen-units tuning, disable debuginfo and cap Cargo jobs at eight. Main additionally serializes the four largest crates, uses system libraries and builds dependency artifacts separately. These affect build/link behavior, not provider/TUI/settings policy patches.

The recipe installs the upstream complete-package manifest/layout, three executable links, rg and Linux bwrap. Its `doCheck = false` and default version install check are not whole-runtime acceptance. The downstream materializing assembly and later protocol/runtime acceptance remain separate requirements.

## Supported override boundary

Both pinned 91ff and immutable current-main recipe expose:

- `versionData` (default JSON), `version`, `hash`;
- `srcOverride ? null` (there is deliberately no `src` argument), `sourceRoot ? "source/codex-rs"`;
- `cargoVendor ? { cargoHash = versionData.cargoHash; }`;
- `librusty_v8 ? mkRustyV8Archive versionData.librusty_v8` and the archive helper itself.

Pinned recipe bytes: 6067; SHA-256 `b361fc99ac33a98519dbde0a18656338d2e161fb1e9997a7e3e9e6e346f937df`. Only its parameter/builder contract was inspected here; architect's existing patch inventory was retained.

The smallest prospective selection change can use the existing Codex package's `.override` with `version = "0.172.0"`, a verified source `hash`, a matching `cargoVendor.cargoHash`, and matching `librusty_v8`/`versionData` inputs as necessary. Leaving `srcOverride = null` expands the recipe to `fetchFromGitHub { owner = "openai"; repo = "codex"; tag = "rust-v0.172.0"; ...; }`; the tag is this function's expected expansion, not a P10-verified source commit. If an independently fixed source is supplied through `srcOverride`, it supersedes that fetch and its `hash`; the package version and vendor/V8 bindings still need explicit consistency.

Keep all other arguments/default patches, compile workarounds, install layout and downstream `mkCodexPackage` unchanged. A Codex-only override of the existing pinned input can leave all other llm-agents packages and transitive locks unchanged. This is a supported parameter route, not proof that 0.172.0 builds against that older toolchain/helper contract.

Main has an important different Cargo contract: `buildRustPackageCached` requires `cargoHash`; it hashes the recursive vendor output **plus a workspace skeleton**, and validates the normalized vendored lock against source. Its hash differs from ordinary `rustPlatform.buildRustPackage` (used by pinned 91ff). Do not mix these hashes or assume a `cargoLock`/`cargoDeps`-only override bypasses main's required hash. Main's V8 helper accepts version/profile/baseUrl/per-system hashes and optional `srcBindingHashes`, exposing the selected binding through `passthru.srcBinding`; its recipe forwards this into `RUSTY_V8_SRC_BINDING_PATH`.

## Missing values and compatibility limits

For 0.172.0 P10 has **no verified** source commit/NAR hash, recipe-specific Cargo hash, V8 version/profile/base URL/archive/binding hashes, or built/native identity. B owns official native-reference artifacts, which were not duplicated. No 0.171.0 value is an asserted 0.172.0 value.

Static risks to resolve during authorized implementation/verification: active daemon patch applicability to 0.172 `prepare_install.rs`; expected sourceRoot/Cargo.lock/workspace/binary/layout continuity; current compile substitutions still matching; correct Rust/toolchain/system-library and V8/binding ABI; older pinned archive-helper/environment support if that route is selected. No source was retrieved to settle these, and no application behavior patch is implied by these risks. Cache availability, build time and native behavior remain unknown.

Advancing the entire llm-agents input to main is broader than a Codex-only override: it changes every package definition and the following transitive pins. Preserve unrelated packages/inputs or assess this deliberately; no lock update was made.

| Input | Current 91ff subtree | Main d70 subtree |
| --- | --- | --- |
| nixpkgs | `f20cd90e28fe0403873f473b29e42662cd86e8c4` | `93a9ed0a866099a230ed5146a5bb7d16fd5c9b14` |
| bun2nix | `07a5bfc8ac36c5370199343fa620b69f63186e33` | `b8243c1e7ccacfe66210311884708687c883ae47` |
| flake-parts | `024633cd702b10285db5cb19b40ad48d2399ba60` | `ea2630b7470978622c7689a1ff75d2b389175399` |
| treefmt-nix | `0d6d739a833ba9a9c93034862e4a7b061a062a1c` | `a0a97e31a897a3537eea5c49df4f8adaa83b3b37` |
| systems | `d36eeed142f88b5a636f2e3856a53c61654cf29b` | unchanged |

## Handoff

P10 performed official metadata/raw-file reads and local identity/declaration reads only. No clone/fetch/source-tree/archive retrieval, eval, build, realization, native probe, source/index/ref/manifest edit, deployment or lifecycle action. All owned commands joined. This note is the sole P10 file; no tracking commit or shared evidence append. Lead owns scope/pins and future release; architect owns package-update design; B owns official native evidence. P is parked after reporting.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-08-codex-version-update/
