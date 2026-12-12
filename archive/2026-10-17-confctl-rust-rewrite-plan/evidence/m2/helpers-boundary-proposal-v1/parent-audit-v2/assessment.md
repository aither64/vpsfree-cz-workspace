# Helper Phase A parent audit

The one actual resolver operation completed native 0 in 15.576 seconds. It ran
only versions, initial metadata, locked fetch, locked metadata and the all-target
feature tree. No build/test/native helper or live source promotion occurred.
The first utility startup stopped at the stale pre-release condition and ran no
operation; its raw trace is retained separately. A fresh utility received the
already-granted release and ran the exact frozen operation once.

The input lock SHA256 is
`0b64f6d9ea5683bbe939f7845db52eec6deb6233c837cdb17eb56a4be348addd`;
the scratch output is
`4bb2674a43e2bbed2334fe23a33b7fd7472cd86256ae4db7a1c60e891961c5f2`.
All 143 existing package name/version/source/checksum records remain. The
119 additions produce 262 resolved packages. Both direct releases and their
published checksums match the accepted pins. All 261 registry archives were
verified against the lock; all 7,664 files in the 119 added archives match the
extracted source. Every resolved manifest hash matches the captured metadata.

## Existing edges and feature selection

| Existing node | Change and source evidence |
| --- | --- |
| confctl 3.0.0 | Adds only reqwest 0.13.5 and async-compression 0.4.51. |
| cc 1.8.0 | Adds jobserver 0.1.35 and existing libc 0.2.191. AWS-LC-sys 0.46.0 explicitly requests cc's parallel feature; cc's manifest maps it to those edges. This is build-time crypto support. |
| getrandom 0.4.3 | Adds js-sys, wasm-bindgen and rand_core in the resolved optional graph. Its manifest maps wasm_js/sys_rng to these dependencies; the optional quinn-proto wasm dependency supplies wasm_js. The captured actual all-target feature tree excludes quinn/rand/rand_core and the getrandom wasm_js selection. No Linux random-backend change is inferred from the lock alone. |
| errno, mio, rustix, socket2, tempfile, tokio | Six text-only lock disambiguations after adding other versions of getrandom/windows-sys. Normalized dependency identities are unchanged; no removed edges. |

Reqwest enables exactly rustls/system-proxy and their internal TLS feature
closure (`__rustls`, `__rustls-aws-lc-rs`, `__tls`). No reqwest default,
automatic-codec, JSON/query/form, stream, cookies, native-TLS, http2 or http3
feature was selected. Async-compression enables exactly gzip/tokio/zlib;
compression-codecs and flate2 supply the explicit Rust decoding path. No extra
direct futures crate was added. The source manifest records all target/build
dependencies, including AWS-LC and platform certificate/proxy components.

Metadata/lock contains 24 added packages absent from the captured actual
all-target feature tree, including quinn/ring and zlib-rs. They are retained as
Cargo's resolved optional closure, not claimed HTTP3/alternative-codec runtime
selection. The tree contains 225 unique package name/version pairs, 95 new.
Do not prune the lock by hand or treat the metadata union as a build trace.

Reqwest intrinsically compiles tower-http follow-redirect support. The exact
helper source disables redirects with Policy::none and disables all automatic
decoders; native redirect/header/codec behavior remains a separate gate. This
audit does not substitute features for actual HTTP parity tests.

## Licenses and notices

All 119 added packages have license declarations and retained license-text
provenance. The archive export contains 207 license/notice files. Four Android
crates (jni, jni-macros, jni-sys-macros and platform-verifier-android) omit
standalone texts from their published archives. Both MIT and Apache texts were
recovered from each exact `.cargo_vcs_info.json` upstream commit, using eight
successful public source requests with URL/status/content hashes. No package or
dependency input was changed.

No incompatible or unidentified license expression was found. MIT alternatives
cover the ordinary dual-license cases, including legacy `Unlicense/MIT` where
the actual LICENSE-MIT was checked. Preserve all AND-clause notices for AWS-LC
and ring. Their OpenSSL/BoringSSL-derived terms are modern Apache-2.0/ISC, not
the former OpenSSL advertising license. AWS-LC's jitterentropy clause expressly
elects BSD-3-Clause over GPL-2.0; the package text and underlying notices are
retained. Other source terms are the permissive BSD/ISC/0BSD/MIT-0/Zlib families.

Unicode-3.0 requires its copyright/permission notice with copies or associated
documentation; those notices are preserved. The wasm-only CA data's
CDLA-Permissive-2.0 permits sharing with the agreement text and does not impose a
license on results. Its agreement is preserved as well. These are compatible
with the existing GPL-3.0-only combination when applicable conditions are met;
the future distribution must carry the retained notices. No package/closure or
distribution acceptance is inferred from this source audit.

## MSRV and remaining gates

No declared MSRV exceeds 1.88. Seven new ICU packages declare exactly 1.88;
the direct releases declare 1.85 and 1.83 respectively. Fifty-three full-graph
packages omit a declaration, including 31 additions (28 appear in the all-target
feature tree). These remain unknown, not an inferred lower requirement. An
actual qualified Rust 1.88 compile remains separate and unrun; pinned 1.95
metadata/first compilation cannot establish that gate.

The final 714-file source/lock proposal is hash-bound in
resolved-source-sha256.json and root-output-proposal.json. It changes the four
declared roots over the accepted channel base plus the exact frozen helper25.
Live base689/helper25, modes, all15 verification inputs and flake/Gem inputs
remain unchanged; index empty and HEAD remains 448cca5. No root or lock has
been promoted. Lead graph/source disposition and a separate compiler slot are
required before Phase B.

The helper source is uncompiled/unformatted. No ordinary tests, ignored
record-only JSON/codec cases, watchdog fixture, TLS/proxy/redirect/native helper,
minimum-Rust/cross-architecture or package wrapper gate ran. No advisory database
was queried; dependency vulnerability qualification remains separate. Existing
channel/native/numeric/service/Nix results remain attributed without reruns.

Parent audit v1's attempt to read Cargo's absent private checksum sidecar failed
before source inspection and is retained. The corrected read-only parent audit
compares the already verified crate archive directly; it ran no Cargo or test
command and altered no source/cache input. All raw startup/audit failures remain.
