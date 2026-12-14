# Large scripts in the NixOS test driver

A NixOS test can render and pass `nix build --dry-run` yet fail to start its
driver builder with `Argument list too long` (`E2BIG`). Evaluation records
the derivation and the dry run resolves its build plan. The environment
limit is enforced when Nix executes the builder. On Linux with 4 KiB
pages, a single environment entry can occupy at most 131,072 bytes,
including the variable name, equals sign, and terminating NUL. The pinned
driver exported `testScript` as a 143,288-byte entry.

Follow the driver override in dev-workspace's `nix/tests/session-creation.nix`.
Append `testScript` to the existing `passAsFile` list and assert that the
pinned build command contains `echo -n "$testScript"` before replacing it
with `cat "$testScriptPath"`. This keeps Ty and Ruff checking the full
script and preserves the driver's normal runtime script copy. When a
render grows, inspect the evaluated driver's exported entry sizes. A
driver-only build exercises the actual launch and checks, and lets you
compare its installed `test-script` with the exact render.

The Fork transition driver at fixture revision `f763a892` built with a
197-byte maximum exported derivation entry. Ty and Ruff both passed, and
the installed `test-script` matched all 143,276 rendered bytes.
[Snajpagent portal integration](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-snajpagent-portal-integration/)
