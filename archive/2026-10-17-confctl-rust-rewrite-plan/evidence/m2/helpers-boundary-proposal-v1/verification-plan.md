# Proposed helper registration and dependency boundary

Preparation only. No live registration, dependency resolution, formatter,
compiler, helper process or qualification driver has run for this proposal.
The channel commit/publication handback is terminal. The base is exact feature
HEAD `448cca5ca81cc4cb9f3f75e2ae6b71cf28f02f92`, tree
`03ec1df8714757cd5f55e3c9e00c5cef926af858`.

## Frozen source and owner boundaries

`source-inputs/` contains the accepted channel 689 files plus exactly the 25
files in owner1's immutable helper-v2 packet `15b24c8f...`. Only three registered
files have proposed changed bytes: Cargo.toml, remote/mod.rs and the JSON
PROVENANCE consumer wording. The existing Cargo.lock is the exact unresolved
input. `root-plan.json` binds all four root before hashes and the three known
after hashes; the lock output deliberately has no claimed after hash.

Cargo adds exact `=0.13.5` reqwest, defaults disabled, only rustls/system-proxy,
and exact `=0.4.51` async-compression, defaults disabled, only tokio/gzip/zlib.
Exact constraints keep the accepted direct versions from drifting during
resolution. All previous declarations/features remain unchanged. Four helper
bins join the existing confctl-rust target while autobins remains false. One
harness-free `[[test]]` registers the standalone watchdog fixture; it is never a
product bin or installed artifact.

The four remote modules need public visibility for their frozen standalone bins
to reach concrete entry functions across the library boundary; ruby_integer is
private and existing crate-private json remains. lib::remote already exists.
PROVENANCE names both runtime-kernel state and builder generation/index pretty
writers, retaining its purpose-specific scope, all licenses/source hashes and
frozen numeric fixtures. No lib/Nix/flake/package/wrapper/default/site/API/core
route or common error/process/feature change is proposed.

Owner1 owns all helper code/tests and corrections. Its bound agreement is
`owner1-helpers-v2-source-agreement-v1.json`, SHA256
`6605299d28f4f37e63b5ba44d8f60c9b8efad12accdc7214f24fa898f09a5708`.
It freezes exact25 current/export hashes, the three registration requests and
22 ordinary plus one ignored record-only test. Use the immutable export rather
than broad copying evolving remote/bin directories. Concrete compiler/style
findings return to owner1, retaining the failed source/check packet unchanged.

## Phase A: one scratch resolution operation after lead release

Reserve one fresh retained Luna/low utility, full_access with explicit
danger-full-access/approval_policy never. It runs exactly once:

```
python3 /home/aither/workspace/ai/vpsfree.cz/work/2026-10-17-confctl-rust-rewrite-plan/evidence/m2/helpers-boundary-proposal-v1/resolve-operation.py
```

The launcher uses the complete frozen path flake:

```
nix develop path:<proposal>/source-inputs --no-write-lock-file --command python3 <proposal>/resolve.py
```

Its cwd is the actual confctl worktree. Snapshot/shell-hook flake, lock, Nix
devshell and Gemfile/lock inputs plus the live 689 registered/25 held helper
bindings are checked before/after. The driver copies the 714 source inputs into
a new retained resolution-v1/source directory and runs only:

```
cargo metadata --format-version=1 --manifest-path <scratch>/Cargo.toml
cargo fetch --locked --manifest-path <scratch>/Cargo.toml
cargo metadata --locked --format-version=1 --manifest-path <scratch>/Cargo.toml
cargo tree --locked --target all --edges features --manifest-path <scratch>/Cargo.toml
```

The first metadata invocation resolves additions against the copied existing
lock. There is no blanket cargo update or generate-lockfile. Only scratch
Cargo.lock may change. All inputs and every other scratch file stay hash-bound.
Complete stdout/stderr/native status, resolved metadata, all-target feature
tree, manifest hashes, lock before/after and package/edge delta are retained.
The utility neither diagnoses/retries nor applies live source.

Parent audit precedes compiler acceptance. Require both direct versions and
published archive checksums exactly: reqwest
`16a1cfa75cc186dd73d5818e510e042e40927bccc9c236b061cea97e1eb08029`,
async-compression
`9d5755640120b24961f8231e05892e4a4f7e0d04e8aeca161508c9c397946970`.
Every existing locked name/version/source/checksum must remain present unchanged;
any required version/edge change is separately explained and returned to lead
before promotion. Record every added package/checksum and the complete resolved
target/build/dev graph, source manifests, enabled features and licenses/notices.
Audit AWS-LC/platform verifier and codec build dependencies as part of that graph.

Require reqwest's automatic gzip/deflate/brotli/zstd, stream/json/query and other
unrequested features to stay disabled; no extra direct futures/stream crate.
Transitive futures/bytes crates are inventoried rather than confused with a new
direct dependency. Review GPL-3.0 compatibility and retain required notices;
unresolved/missing SPDX/license-file data requires source inspection. Capture
declared rust-version for all nodes and reject an unexplained requirement above
1.88; missing declarations are unknown, not proof of compatibility. If advisory
checks are used, bind the installed tool and exact advisory database receipt,
with no new dependency/tool installation hidden inside the operation.

Pinned 1.95 compilation cannot establish the project's 1.88 MSRV. The actual
minimum-Rust build remains a separate qualified-toolchain gate until executed;
neither metadata declarations nor first compilation will claim it passed.

After audit, send the exact lock delta/output hash and revised final source
manifest for lead/source readback before live promotion or compiler launch.
The initial resolution slot grants no automatic second operation.

## Phase B: first compiler/test operation after graph/source agreement

Freeze channel base + exact helper25 + agreed root3 + exact audited lock, with
full path flake/source/mode/toolchain/verification-input receipts. A second fresh
retained Luna/low utility owns one operation and an initially absent unique
target. Its compiler environment is allowlisted; TZ=UTC is explicit for original
netboot fixture timestamps. Proposed commands:

```
cargo check --locked --all-targets
cargo test --locked --no-run --all-targets --message-format=json -v
cargo build --locked --bins
cargo test --locked --lib <each exact focused22.json name> -- --exact --nocapture
cargo fmt --all -- --check
cargo clippy --locked --all-targets -- -D warnings
```

Record and assert each selected Rust case ran exactly once. Metadata/artifact
and verbose compiler receipts must establish all four helper bins plus existing
confctl-rust and the harness-free test-only fixture compile. Require actual
cfg(test) for its barriers/private seam without libtest main/threads, and confirm
installed/product bins do not receive those test-only capabilities. If Cargo's
native harness=false invocation does not supply that contract, retain the exact
failure and return to lead/owner1; never set global cfg(test) or run a host path
as a workaround. Clippy must show actual Checking confctl, not a reused cache.

Only the 22 ordinary tests are run. They use owned temporary paths and fake
children; do not invoke the standalone watchdog binary or product operational
entry against /run/current-system. The one ignored HTTP record-only unit is
compiled and listed separately, never counted as accepted execution. No new
expectations, parser normalizations, helper runtime protocol or unsafe code.

The retained helper-v2 source has never been formatted/compiled. Any parser,
type, style, dead-code, dependency or runtime finding remains native failure;
owner1 supplies a separately bound correction. There are no suppressions,
silent fixes, changed assertions or watcher retries. Reuse the passing channel,
native, numeric/service and Nix evidence unless an actual changed dependency or
source behavior creates an identified affected concern.

## Subsequent gates remain separate

JSON7 and codec21-by-index/image record-only comparisons, the six watchdog native
cases and containment/fault tests, full helper effect/parity/CLI error inventory,
TLS/CA/hostname/proxy/redirect checks, trailing/member/empty decoder dispositions,
package fields/wrapper argv0/quotes/closure/old-JSON transitions, both supported
architectures and actual minimum Rust remain unrun. First compilation is not
semantic completion or package/default/site/deployment/final-review acceptance.
Ruby remains default. No staging/commit/publication is authorized by this plan.
