# Qualification2: exact 4722

Head: `4722fd5dbf61ae70949ca858d8f6fe60af606587`  
Tree: `34afc4e0754c2f3425ba50233f77a4a05b21152b`

- Default `cargo test --workspace --locked`: exit 0, top-level 618 passed,
  0 failed, 2 ignored. Nested subprocess summary excluded.
- Public and Rust aliases select the same fresh derivation; `doCheck=1`.
- Public release compilation passed; package library tests failed:
  453 passed, 1 failed, 1 ignored. Builder101/Nix1.
- Failed test: `app::gen_data_tests::gen_data_body_and_native_nix_cancellation_join_and_prevent_publication`,
  line758: empty PID marker caused ParseIntError Empty.
- Repaired input_git lock regression passed.
- Smoke/shellSelection/installed/manual/notices/closure were not reached.

Source: `/nix/store/vfn1ja3fmwq8nsbbvd03640f95iflfvb-source`  
Derivation: `/nix/store/45mg5ls16g03f900vlz92kalp6gjq7mr-confctl-rust-3.0.0.drv`  
Expected (not successfully built) output:
`/nix/store/gvf1cr53gfg6pd617h2fx81jqirah9n9-confctl-rust-3.0.0`

Full commands/logs/status: `logs/`, `package-binding.json`, `status.txt`.
UTC: 2026-10-25T14:54:22Z–15:04:25Z. Native75122 terminal1/closed.
No unexpected kernel build, retries, filtering or product behavior changes.
Exact HEAD/tree and clean tracked/index state confirmed after failure.

Cause: shell redirection exposes nix-blocked before printf writes its PID;
the observer waited for existence only. Owning correction writes a same-dir
pending file then renames it before unchanged exec sleep. Cancellation130,
privacy, preserved files and PID-gone assertions remain unchanged.
Only `src/app/gen_data_tests.rs` changed (+2/-1).

Affected closure evidence: `../sdk-gen-data-readiness-1/`.
Whole fmt0, locked workspace/all-target/all-feature check0, strictClippy0,
all8 gen_data module tests passed. UTC15:07:30Z–15:08:18Z,
native19463 terminal0/closed. Source READY/FROZEN, no Git/index/commit.
Root direct step9 acceptance and serial SDK62/port63 reconstruction release
are pending before any new-head qualification. Prior failed evidence retained.
