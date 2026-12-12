# Prototype producer remediation

SOURCE_READY; the owned source/index path is frozen for root takeover at
HEAD `406bdaea74a90542cbd43b3df96dc0cd6a6dc079` in
`confctl-dependencies-assembly`. Only `experiments/confctl-go/package.nix` was
edited/staged. Other index entries were unchanged by staging; no other changed
paths were present at the final capture. Imp3's concurrent prompt work was not
edited or staged by this owner.

The producer now imports the shared ordinary vendorHash. Its existing
`share/doc/confctl-go-prototype` destination gains `dependencies/` containing
the selected licenses/go LICENSE files and NOTICE, plus the two current compiled
gen-data notices. All three existing notice paths remain exact. Reversing only
the selected import and additions restores exact HEAD source bytes; entrypoints,
pname/version, source, CGO1, ldflags, checks, wrappers and fixture substitutions
are preserved. Common actual hashes, manifests and lockfile remain unchanged.

`prototype-remediation-preimage.json` and `prototype-remediation-source-ready.json`
bind exact pre/post byte lengths, SHA256 and index blobs. The source changed from
1381 bytes/SHA c1570274… to 1851 bytes/SHA fe88eeb3…; the staged blob is
`ad12d691d2603d77cbf48604175a958f41c39de6`.

Declared nixfmt/check passed (0.038/0.046s), all three affected Nix parses passed,
and working/staged whitespace passed. `prototype-remediation-source-check.json`
records exact source reversal and required notice existence. The distinct
`prototype-remediation-*` command receipts retain argv/environment/status/time
and paired raw streams. No product, native test, hook, signing, commit, ref or
network action ran. Existing completed review406 remains unchanged: this is a
later architect observation and selected owning fix, not a backdated finding.

The allowed offline bounded evaluation failed native1/0.124s before reaching
producer attrs because sandbox access to Nix's existing Git-cache lock is
read-only. Exact stderr is retained; no alternate cache, retry or bypass was
attempted. Root can evaluate the frozen source with:

```sh
nix eval --offline --impure --json --option allow-import-from-derivation false \
  --file evidence/dependency-api-packaging-implementer4-v1/prototype-remediation-eval.nix
```

The selector inherits the existing b8 locked caller/final manifest assertions,
then asserts the shared vendor hash, CGO1 and unchanged subPackages and returns
the actual rendered postInstall. Root should retain its JSON output, then pass
only the `postInstall` string to declared Bash's `--noprofile --norc -n` over
stdin (for example with Python json.load and subprocess.run). Rendered Bash
syntax remains pending that actual evaluation; no reconstructed stream is
claimed. This command performs no product build.

The existing `product-selectors-api.nix` gains only `prototype` for later
root-owned affected review/build acceptance. The dependency-only selector is
unchanged. Root owns ordinary amendment/history folding into the earliest
owning graph, affected review and actual prototype/fixture build acceptance.
No prototype build acceptance follows from this handoff. Original WIP and all
accepted old refs/worktrees were untouched. No new product prose was needed for
this producer correction; root can link this compact record in state/artifacts.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
