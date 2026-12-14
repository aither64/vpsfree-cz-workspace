# Review of the syslog-exporter toolchain

Package L in [design.md](design.md) updates the exact development pin to
match the Nixpkgs 26.11 stable set in configuration. Worktree
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/syslog-exporter`, target master,
base 4fc468357bfe1c6b4adfecda5b6642222d14298c and head
ac9617fe026f7f603ba7d71ad40c3d54ca3bd973. The latter is the only commit
in the complete base-to-head series. Its subject is “Align the development
toolchain with Nixpkgs 26.11”. Use that range for the complete Git diff.
Only flake.nix, flake.lock, rust-toolchain.toml and current README guidance
changed. The four files select and describe the same toolchain. There
are no migrations, repeated streams, obsolete commits, releases, prior
integration or candidate deployment.

Exact pin 718f670e845328e9c2cecdd832835712b2cbd065 (26.05) moved to
66c57d8321982360dbdfea29dc7815778ae28b97 (26.11). Final source metadata,
Nix parse, semantic lock structure, whitespace and both Linux packages
and shells evaluated. Actual rustc 1.99.1 and Cargo binary 1.99.0 ran.
Rust pin and README claim the Rust release. Frozen and hooked
`scripts/check` passed (9 Python, 8 Rust unit, 11 contract, 6 runtime).
CI's sandboxed package build follows review. The README tells contributors
which compiler and development flake pin to use. Existing fixture
README owns the historical rsyslog capture revision and preserves it.
Application source, runtime config, FIFO and metrics have no diff.
Source rollback reverts the commit. Low-risk independent development
toolchain. Retained reviewer0 covers general whole-history review.
