# IT-F1 signal probe v4 Bash input context — prepared, not executed

The actual v1 run failed all four rows during initial settings evaluation:
Nix found the shared workspace Git ancestor and rejected each untracked flake.
There was no prompt or signal delivery, every native exit was1 and every footer
said failed. V2 then failed its ancestor guard on `/tmp` before creating any
fixture/results directory or process. Root supplied that marker diagnosis;
preparation never inspects or modifies `/tmp/.git` or foreign state.
All prior packets and failed receipts remain unchanged. The preserved v3
failure-inputs.json retains the v2 guard-failure hashes. This packet's separate
failure-inputs.json binds v3. This is a fixture producer correction only.

V3 subsequently passed all six private Git steps in each row and reached real
settings evaluation. Inventory realization then failed before the prompt:
its builder was a context-free JSON string, so the daemon sandbox lacked the
retained Bash closure. All four rows exited1 with a failed footer, no atPrompt,
no selected signal delivery and a joined owned session. failure-inputs.json binds
those actual raw receipts. Status1 is not accepted cancellation evidence.

The ONLY generated-producer change is:

```nix
builder = builtins.appendContext "<required Bash bin>" {
  "<required Bash store root>" = { path = true; };
};
```

The exact same Bash executable string is retained; the context now declares its
store root as a constant dependency. The matching Nix2.34.8 local manual documents
appendContext and this store-root context form; nix-context-reference.json binds
its doc output to the actual wrapper-bound Nix derivation. This declares a
build input whose runtime closure can enter the ordinary sandbox. It does not
change host sandbox policy. “No inputs” here means no external flake inputs;
the Bash runtime closure is explicitly a derivation input.

Before selecting the four-row run, ROOT must independently qualify the EXACT
generated flake producer with the retained Nix, using its literal AST string and
the same three substitutions (SYSTEM, BASH_ROOT before BASH). No probe module
import or main call is needed for that qualification. Capture the actual drv:

1. Evaluate the generated flake expression's
   `((<exact flake expression>).outputs {}).confctl.machinesJson.drvPath`.
2. Inspect `nix derivation show <drv>`: builder must equal the required Bash bin,
   inputSrcs must contain the required Bash STORE ROOT (not its executable),
   and system/args/text/preferLocalBuild/allowSubstitutes must remain exact.
3. Inspect the root's realized runtime closure with the retained Nix; preserve
   raw evidence that Bash and its loader/libraries are available. Root may then
   qualify this sole tiny inventory realization under normal daemon sandboxing
   before deciding whether to release another four-row probe. Nothing here
   claims that these evaluation, closure or realization steps have run.

For the historical v3 supplied Bash, the corresponding root is
`/nix/store/1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9-bash-5.3p9`; this is a documented
readback, NEVER a runtime default. Root supplies the actual required argument.
All private Git, source visibility, CLI, open-input, native executable/PID/start,
session, prompt, signal, footer, raw capture, no-effects and cleanup code stays
byte-identical to v3. The five exact source substitutions reverse to v3.

V4 retains the fresh owned `/tmp` root but permits an ancestor repository. Each
row gets its own private `.git` directory. Explicit native Git operations target
only that row, with system/global config disabled, an empty init template and
`core.hooksPath=/dev/null`. Initialization and add use explicit private git-dir
and work-tree paths. Only `flake.nix` is staged; no commit, trust installation,
foreign index/ref or workspace Git operation is used.

Before launching the CLI, ordinary discovery must report the row's exact
top-level and Git directory, `ls-files` must return only `flake.nix`, and the
staged blob must equal its written bytes. Exact Git argv/environment/status/
duration and raw streams are retained per row. Repository setup has its own
bounded native calls and does not consume the original CLI prompt deadline.

Root may select this finite probe only after shared-policy quicks, the ordinary
owning fold and accepted narrow-fix disposition. A fresh Luna/low utility later
owns execution. This packet grants no runtime release and changes no application
source or installed26 selection.

`probe.py` has four fixed rows: normal INT/TERM return1; prototype INT returns130
and TERM143. Both must exit normally with native signal null. Each real wrapper
uses a fresh owned local no-input flake, whose inventory derivation is narrowed
from `fixture_installed_tui_build`. The only machine targets `localhost`; no SSH,
API, deployment or deletion route is requested. Real local Nix settings/inventory
children run before the prompt. They are expected setup, not mocked tools.

The existing `test-connection` route prints `Continue? [y/N]: ` before its
connection child. The probe leaves the native stdin pipe open with zero bytes,
observes that exact prompt and the same live PID/start/session, verifies the
wrapper reached its real ELF, and sends one signal to that direct PID. At that
point its session must contain only the CLI. There is no yes, newline, EOF,
synthetic child, PATH fake or elapsed-time waiting threshold.

After the joined exit, stdout/stderr remain separate raw files. The probe
requires exactly one uncolored terminal `Timing: canceled (exit N)` matching
the actual status. It validates RFC3339 timestamps and exact three-decimal
Evaluation/Build/Prompt wait/Other/Total durations. Connection tests must remain
unseen. Retained raw logs must contain only the actual Nix setup commands, with
no connection child; no generation state, lockfile or result summary may appear.
The independent existing installed26 captures may corroborate the normal lane;
they do not supply the prototype rows or expand that case count.

Required runtime inputs have no revision/output defaults:

- `--core-revision`: actual final40-hex head after the owning fold/disposition.
- `--products-identities`: actual final product identity JSON with
  `coreRevision` and `products.normal/prototype.{output,derivation}`.
- `--products-receipt`: actual successful product receipt, `head` matching the
  supplied final revision and `status: 0`. Root checks its wider provenance.
- `--normal-bin` and `--prototype-bin`: exact absolute ordinary wrapper paths
  under those outputs, ending `/bin/confctl` and `/bin/confctl-go-prototype`.
  The input binding retains wrapper and real wrapped ELF SHA256 values.
- `--bash-bin`, `--bash-store-root` and `--system`: concrete retained Bash
  executable, its exact `/nix/store/<hash>-<name>` root, and native system.
  Both Bash paths are REQUIRED, with no defaults. Before fixture creation the
  root must be a canonical existing store directory and the bin must be exactly
  `<root>/bin/bash`, executable, with its resolved file still inside that root.
  The original executable/hash binding stays; input-binding.json additionally
  records bashStoreRoot, bashBinRelativePath and bashBuilderContext. No nixpkgs
  lookup, store import, impure storePath or alternate tool occurs.
- `--git-bin`: required absolute retained native Git executable in `/nix/store`;
  its path and hash enter input-binding.json. No ambient Git or inherited
  external GIT_* state supplies fixture ownership. No Git command runs during
  this preparation.
- Fresh `--results-dir` under `evidence/invocation-timing-v1`, with an existing
  parent owned by the effective UID. The supplied result directory must be
  canonical, absent and not a symlink.
- Fresh `--work-root` directly under `/tmp`, named
  `confctl-it-f1-2026-10-09-evaluate-confctl-rewrite-language-uid<effective-uid>-<run>`.
  The run suffix must be6–64 lowercase alphanumeric/hyphen characters, starting
  with an alphanumeric. Root supplies the whole absolute path; nothing creates
  a temporary fixture during preparation. The script requires sticky canonical
  `/tmp`, atomically creates the absent directory, and verifies effective-UID
  ownership,0700 mode and emptiness. It does not examine ancestor Git markers.
  Its UID/mode/device/inode and private-row-repository requirement enter
  input-binding.json; observed repository/index facts enter each row receipt.
- Explicit bounded prompt/exit deadlines, unchanged from the v1 interface.

Suggested fresh v4 roots for root's inspection:

```text
work: /tmp/confctl-it-f1-2026-10-09-evaluate-confctl-rewrite-language-uid<effective-uid>-actual-signal-v4
results: <tracking>/evidence/invocation-timing-v1/actual-signal-v4
```

Both must be absent at selection. New repositories and staging apply only to
the explicitly owned row fixtures; workspace and ancestor repositories stay
untouched.

Root command skeleton, not run here:

```sh
PREP=/home/aither/workspace/ai/vpsfree.cz/work/2026-10-09-evaluate-confctl-rewrite-language/evidence/invocation-timing-v1/implementer4/it-f1-signal-preparation-v4
python3 -B "$PREP/probe.py" \
  --core-revision "$FINAL_CORE_REVISION" \
  --products-identities "$FINAL_PRODUCT_IDENTITIES" \
  --products-receipt "$FINAL_PRODUCT_RECEIPT" \
  --normal-bin "$FINAL_NORMAL_BIN" --prototype-bin "$FINAL_PROTOTYPE_BIN" \
  --bash-bin "$RETAINED_BASH_BIN" --bash-store-root "$RETAINED_BASH_STORE_ROOT" \
  --git-bin "$RETAINED_GIT_BIN" --system "$NATIVE_SYSTEM" \
  --results-dir "$SIGNAL_RESULTS" --work-root "$SIGNAL_WORK" \
  --prompt-timeout-seconds "$PROMPT_DEADLINE_SECONDS" \
  --exit-timeout-seconds "$EXIT_DEADLINE_SECONDS"
```

Nix uses the wrapper's real tools and the host's local Unix-socket daemon
(`NIX_REMOTE=daemon`), with no inputs, substitutes or remote builders. This is
the explicit host adaptation from the fixture's guest-root direct-local store:
root must confirm normal daemon access and the retained Bash closure before
selection. Settings apply only to these invocations; no host sandbox setting is
changed. Runtime fixtures/logs are retained; there is no cache/session cleanup.
On partial failure, emergency termination/reaping applies only to this probe's
owned session and is recorded separately; it cannot count as an accepted exit.
Before deciding that emergency signals are needed, the probe polls/reaps an already
exited direct child and ignores zombie/dead members as signal targets. A final
session-empty assertion still follows wait. A failed pre-prompt row remains a
failed row regardless of its native numeric code or successful reaping.

Python AST/static inspection alone is authorized for preparation. No product,
Nix, OS-signal or installed acceptance result is claimed. This pipe-confirmation
probe does not cover PTY terminal signals, later operation phases, arbitrary
external effects, hosted platforms or every cancellation route. Root owns the
actual final source/output/review binding and subsequent acceptance.

V3 actually passed the six private Git commands and initial settings evaluation.
V4's explicit Bash input/closure qualification remains pending, as do actual
inventory completion, prompt arrival and the four executable signal results.
No further concrete inconsistency was found statically. No commit fallback,
sandbox bypass or speculative production correction is authorized.
