### Accepted bounded helper diagnostic port: HELPER-DIAG-01 and KEXEC-03

**Accepted by lead, 2026-10-19, for the exact observed scopes below.** Lead read
the complete proposal and verified the inventory packet hash. This accepts five
HELPER-DIAG-01 rows and the single observed `{bad` KEXEC-03 row as explicit
candidate expectations; implementation and candidate verification remain pending.
The existing CARRIER-01 and KEXEC-02 approvals cover their specific programming
defects only. They do not authorize replacing ordinary Ruby error output.
The accepted HELPER-DIAG-01 family below covers five observed uncaught failures;
the separately accepted KEXEC-03 covers one explicitly rescued JSON failure.
Neither permits a comparator to strip traceback-looking lines or accept any
message from a Rust error's `Display` implementation.

Source authority is R `cc40679d267165aecfa569128438bb55fe910268`, retained under
`tests/compat/helpers/baseline/` with `sources.json`, and described in
`docs/compatibility-site.md`.
The bounded owner1 inventory is
[`evidence/m2/helper-diagnostic-branches-v1/packet.json`](evidence/m2/helper-diagnostic-branches-v1/packet.json),
SHA256 `59aa7841dcc62abd85dbddfa07c507d8f75cafc9f40217d54aca0fd95a765b57`.
It records 32 draft branch groups, their source hashes/functions and six raw
original observations. The original captures under
`evidence/m0-site/full-captures/` remain authoritative, including complete raw
stderr, exception class, native exit/signal and `observation` effects. The packet
is an inventory, not proof of candidate behavior. No new original probe or Rust
verification was run for this design.

**Finite observed mapping.** Each row has helper exit **1**, signal **null**;
these are helper outcomes, not a new rule for child status or signals. `\n`
means one LF byte. `<ROOT>` below denotes only the existing per-fixture root
binding; production prints the actual supplied value. There is no new general
path, error or stderr normalization. Inherited child stdout/stderr remain
unchanged; the fixtures below supply empty child streams.

| Fixture / branch | Original primary and class; R source | Accepted exact helper stderr | Preceding stdout and effects retained |
| --- | --- | --- | --- |
| `carrier-nix-failure` / `C-child-status` | `nix-env -p <ROOT>/profile --set /nix/store/fixture failed`; `RuntimeError`; `carrier-env.rb:67-77` | `nix-env -p <ROOT>/profile --set /nix/store/fixture failed\n` | Empty stdout; exactly `system [nix-env,-p,<ROOT>/profile,--set,/nix/store/fixture]`; no callback, captured file/check/temp effect. The fake command observation does not prove real profile state. |
| `carrier-callback-failure` / `C-child-status` | `<ROOT>/on-change failed`; `RuntimeError`; `carrier-env.rb:57-77` | `<ROOT>/on-change failed\n` | Empty stdout; successful profile command first, then exactly `system [<ROOT>/on-change]`; no further command or invented profile rollback. Captured files empty, check null, temporary files empty. |
| `netboot-invalid-0` / `B-metadata-JSON` | `expected object key, got 'bad' at line 1 column 2`; `JSON::ParserError`; `build-netboot-server.rb:805-815` and locked JSON 2.21.2 parser | `Invalid machine metadata JSON: <ROOT>/profiles/confctl-node-1-link/machine.json\n` | Empty stdout; exactly `lock.open`; old `http -> http.old` and `tftp -> tftp.old` plus sentinel bytes unchanged; no staging/publication, child, HTTP or temp effect. |
| `netboot-invalid-1` / `B-current-link` | `No such file or directory @ rb_check_realpath_internal - <ROOT>/profiles/confctl-node`; `Errno::ENOENT`; builder `load_machines:174` | `No such file or directory: <ROOT>/profiles/confctl-node\n` | Empty stdout; exactly `lock.open`; same old roots/sentinels unchanged; no staging/publication, child, HTTP or temp effect. Applies only to ENOENT from this current-profile resolution. |
| `netboot-publish-failure` / `B-publish-status` | `Failed to install new root to <ROOT>/tftp`; `RuntimeError`; builder `RootBuilder#install:226-231` | `Failed to install new root to <ROOT>/tftp\n` | Exact existing machine/generation listing on stdout; `lock.open` then exactly `system [<ROOT>/tools/bin/ln,-sfn,tftp.abcdef,<ROOT>/tftp]`. Both generated staging trees remain, old published roots/sentinels remain; no HTTP-root publication or later old-root cleanup. Compare all 52 captured file entries, not just symlinks. |
| **Separate KEXEC-03:** `kexec-json-failure` / `K-caught-JSON` | Explicit `rescue JSON::ParserError` prints `ERROR: Could not parse JSON: expected object key, got 'bad' at line 1 column 2\n`; no escaping exception; `kexec-netboot.rb:184-198` | `ERROR: Could not parse JSON: invalid JSON at line 1 column 2\n` | Empty stdout; exactly one HTTP index request to `http://boot.fixture.invalid/machines.json`; no image, child/kexec, file/check or temp effect. |

The first, second and fifth rows preserve application-owned raise messages,
including their contextual command/path values, and replace only the Ruby
exception envelope. Commands use the original space-joined display contract;
that text is never reparsed to execute a command. The metadata row replaces
runtime-specific parser prose with a concrete failure category and the exact
attempted lexical metadata path. The current-link row retains the meaningful
ENOENT reason and attempted path while excluding Ruby's internal operation name.
Other IO kinds are not mapped to ENOENT. Keep typed parse/IO sources available
inside the helper; do not expose metadata bodies, credentials or captured child
bytes through generic Debug/Display or append library prose to these exact rows.

Owner1 confirmed that metadata is read through `link.join("machine.json")`,
not `store_path.join("machine.json")`. Use that attempted profile-link path;
do not canonicalize again or claim it proves the file's race-free identity.
Current-profile resolution likewise uses the actual attempted
`profiles.join("confctl-<name>")`. The new context does not authorize earlier
validation or moving a failure ahead of its source operation.

For accepted KEXEC-03, preserve the exact `ERROR: Could not parse JSON: ` prefix.
Use an owned `invalid JSON at line <line> column <column>` suffix with the parser's
structured `line()`/`column()` values, not its implementation-specific Display.
The accepted coordinate convention is the selected serde_json parser's values
without clamping or a claim of Ruby coordinate equivalence. In particular,
empty/EOF input may report column 0. This is not yet an accepted empty/EOF
expectation: the sole observed syntax case is `{bad`, for which owner1 identifies
1/2. Empty, whitespace-only, truncated, multiline and non-ASCII syntax cases
need a small retained original/candidate table before promotion under a wider
KEXEC-03 scope. Transport/codec truncation fails before this JSON branch and
must not be mislabeled as a JSON parse failure. Do not special-case fixture
bytes or emulate Ruby parser internals to produce the observed string.

