# SDK and input ports qualification

Tested head: `46e38606773417e0724134a257b4afec1a5a0e45`  
Tree: `a1a6c849dd89b9af15a1f5f73a0616fe2cfbf3b4`

- Default `cargo test --workspace --locked`: **0**, 618 passed, 0 failed,
  2 ignored. Excludes one nested subprocess result from the top-level count.
- Public and Rust aliases select the same derivation; actual `doCheck=1`.
- Release package compilation passed; package library tests failed:
  **453 passed, 1 failed, 1 ignored**. Builder status 101; Nix status 1.
- Failure: `operations::input_git::lock_tests::url_lock_wait_is_cancellable_without_initializing_or_removing_shared_state`,
  `src/operations/input_git.rs:613`: nonblocking flock after `drop(first)`
  returned `WouldBlock`/errno 11.
- Smoke, shell selection, installed help/manuals/notices and closure checks
  were not reached. Output below is expected, not successfully realized.

Source: `/nix/store/8n9cvrvqk8pn3qhl0bdiisqmk4bfqbhc-source`  
Derivation: `/nix/store/h4nv11vpgi0kdafwi67km4qm3r5c03w2-confctl-rust-3.0.0.drv`  
Expected output: `/nix/store/pl5023slaj0n22c6wa4ck22nplsbd3zg-confctl-rust-3.0.0`

The first runner ended 125 because its evidence parser expected an older
Nix derivation JSON shape. Actual Nix 2.34.9 response version 4 uses a
`derivations` map keyed by basename and output basenames. The outside-source
continuation corrected that parser and reused completed metadata; it did not
repeat default tests, evaluation, or a build.

Evidence: original `logs/`, `status.txt` (125), and
`package-continuation-1/{logs,package-binding.json,status.txt}` (1).
Original UTC: 2026-10-25T14:25:51Z–14:27:56Z.
Continuation UTC: 2026-10-25T14:29:37Z–14:37:15Z.
Native handles 94929 and 3769 are terminal; no active owned workload.
Final HEAD/tree and tracked/index guards remained unchanged.

Bounded diagnosis: Mirror relies on File close to release flock. Concurrent
fork inheritance could retain the same open file description after parent
close; the exact historical holder is unproved. Owner1 received the failure
for owning diagnosis/repair via root. No product/Git changes or reruns made.
New-head qualification awaits the owning correction and root disposition.
