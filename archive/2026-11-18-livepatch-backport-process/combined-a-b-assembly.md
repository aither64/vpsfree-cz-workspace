# Combined Package A/B assembly

Assembly is complete and clean at `c8bae10f4d3285868443387b97fb178fe02e2458`,
tree `453271a86ff8ed716238b9d26cc76997a3ec8c2d`, on
`2026-12-01-livepatch-legacy-r1-continuity` in the registered
`vpsadminos-legacy-r1` worktree. No publication or integration occurred.

The corrected comparison of exact committed snapshots passes without remaining
drift. All twelve package identities, both service paths and the complete
registered-check derivation/passthru are equal. The earlier mutable-worktree
comparison included four ignored generated libosctl files; correcting the source
authority resolved it without changing the product filter or deleting artifacts.
See [the committed-source receipt](committed-source-comparison.md). The current
head is unchanged and remains held for the lead's review/next-step decision.

## Source authorities and complete history

The complete review range starts at
`c02023fb91aca5dcf098b67ebe43861c23d53bde` and contains exactly five commits:

1. `15944f22efbdd5cc508f81ae398f7dc6abb20ead` — livepatch: recognize the retained release-1 module
2. `1e1c5cd70d2a0d436d54b310f04478f4d5ba6afa` — livepatch: recognize the retained older boot in monitoring
3. `a9e3be6e103fbef3e8b7304e63c92b96d940d94f` — livepatch: use immutable Python numbered-manager config
4. `08354ad30d2dc32feb5160f56eb86ffa14a6a78f` — livepatch: assist blocked transitions and record recovery
5. `c8bae10f4d3285868443387b97fb178fe02e2458` — ruby: isolate local gem and package sources

Package A's four commits remain literal ancestors. Its final authority is
`08354ad30d2dc32feb5160f56eb86ffa14a6a78f`, tree
`381630f7f9a6fff830573d4e7e9d316b54e88cc7`.

Package B's authority is `014426ea6c0c385198ac51b82e2d9d72c68261a3`, tree
`92f3cd207e10a47748dbba89bb3ea44f9ba9ce67`, originally based on
`a0cca9d2237c421e2eb4e20bed4f3255e55badfd`. Its exact patch was replayed as
the fifth commit. The original B commit is not a literal ancestor of the new
branch. Its subject/body bytes are preserved, with message SHA256
`84d2f52d8093daf5073b4c7ef5054f14c80e2f314e8b87969ee80cad196b5f70`.
Stable patch IDs for both old and replayed B ranges equal
`754317b82ebbb23d8fce87d11b3e7cf03769f0f1`.

## Projection and hook proof

The assembly used `git cherry-pick --no-commit` followed by a normal hooked
commit from the exact B message file. No conflict occurred.

- All 20 Package A paths match the A authority's Git blob and mode exactly.
- All 29 Package B paths match the B authority's Git blob and mode exactly.
- The two changed-path sets have no overlap.
- Every path outside their union matches the full-range base.
- Full range: 49 files changed, 7,536 insertions and 1,424 deletions.
- Normal Nixfmt, KernelEntryCorrectness, RuboCop and commit-message hooks passed
  without bypass or warnings. Overcommit 0.76 used the declared Ruby/Gem path
  environment and normal configuration signing.
- `git diff --check` passed. The final worktree was clean after commit, and
  subsequent work consisted only of no-realization evaluation and evidence.

Exact byte/mode records, message/patch equivalence, history, hooks and full diff
are retained in `.combined-a-b-20261202/{projection-proof.json,paths.json,
history.txt,commit.log,full-range.diff,full-range.stat}`. The isolated B branch
and unrelated refs/worktrees were preserved.

## Earlier mutable-worktree evaluation: retained, superseded

The final registered Ruby check was evaluated with offline inputs and import
from derivation disabled, first against the exact clean B authority and then
against the combined source, using the same path-based flake interface.

The combined check's internal baseline/unrelated-config/unrelated-source
identity assertions evaluate successfully. Cross-authority comparison found:

- Registered Ruby check drv changed from
  `/nix/store/b5jyhgi99ibngr81b2y433nqjw84vmz7-ruby-source-gem-isolation.drv`
  to `/nix/store/pk7vm524p3rjrr79xdkbwwkzpz90j3kn-ruby-source-gem-isolation.drv`.
- Eleven of twelve baseline local package drv/out pairs changed;
  `osctl-env-exec` is unchanged.
- The osctld run path changed from
  `/nix/store/lds5h1xi5yv8pc3b0qgm8l4l8h9k32l5-sv-osctld-run` to
  `/nix/store/il5im3daaq58zmb4m6a80mxvscvaqcjp-sv-osctld-run`.
- The oomd run path changed from
  `/nix/store/l13h53clxgi671nmzfqszicr1pv6536k-sv-osctl-oomd-run` to
  `/nix/store/r94lhrfk5kzjsr595cz30hvn8zyw1v3k-sv-osctl-oomd-run`.
- Check inventory names remain equal. The drift cause is not established by
  this package; it is not classified as merely configuration receipt noise.

Complete evaluated values and recursive field differences are retained in
`.combined-a-b-20261202/{B-ruby-authority.json,combined-ruby-inventory.json,
evaluation-comparison.json}`. The comparison guard refused cross-authority
identity equality. Neither the prior registered output nor the prior realized
full-control output was reused for the changed Ruby derivation.

The manager unit derivation and output exactly match Package A's realized
authority:

- `/nix/store/r51czq9b8s2q9nax2n7qhk0p1lq3l42w-livepatch-stack-manager-unit.drv`
- `/nix/store/rm2whgfwraplw79fh3ay42af8h3xz850-livepatch-stack-manager-unit`

All five full producer records are byte-identical to A's retained authority,
SHA256 `fa3b587f95f90c4b174291fcd053d82271dad5cd5872861aec9c713cee8825c2`.
The five-member/24-row qualification plan differs only in `sourceRevision`,
from A's `08354ad30...` to combined `c8bae10f4...`. Exact native producer argv,
JSON and comparison are retained under `.combined-a-b-20261202/`.

## History, migrations, review and remaining boundary

There are no new database or persistent-state migrations and no tracked
dependency/channel/input/generated-artifact update stream. The combined range
retains the four supported A owners and one independent B owner, with no
fixup/WIP or superseded approach added to that range. Existing retained-module,
older-boot and manager/intent compatibility remain A-owned and byte-identical.

The complete-history mandatory-review packet consists of this receipt, its full
diff/projection records, A's immutable `.manager-live-discovery-20261202/review.json`
and `handoff.md`, and B's `ruby-source-isolation-package.md` plus ignored raw
packet. Applicable lanes are General, Architecture/repetition,
Scope/proportionality and Risk/compatibility. The committed-source receipt
resolves the Ruby identity gap; it does not claim another runtime execution.
Independent review and subsequent execution remain lead-owned gates.

Documentation routing remains unchanged: A's operator behavior and recovery
contract live in the livepatch manpage/process/target page; B's source packaging,
check procedure and one-time rollout/rollback restart behavior live in
`docs/os/testing.md#ruby-source-package-isolation`; individual assembly evidence
lives in this session receipt and ignored packet.

All owned command sessions are terminal. No VM, node, CI, deployment, runtime
action, push, merge, producer build, reservation, service, socket or GC root was
created. The only follow-up after the drift report was the explicitly released
committed-snapshot preparation/comparison and receipt updates. No product source
fix or artifact deletion occurred; capacity is released and no lifecycle action
was taken.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
