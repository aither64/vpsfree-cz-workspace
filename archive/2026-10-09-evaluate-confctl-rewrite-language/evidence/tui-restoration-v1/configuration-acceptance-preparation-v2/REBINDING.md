# Active preparation-v2 rebinding

Active final configuration: `15dade203cdde40ae7ca2fc79daacee78043cd51`.
Core remains `c513446fb34cdc328be89acf4c8839903574cf88`.

Only final CONFIG literals changed in selection.nix, verify-installed.py and
RECIPES.md. t3.nix already forwards the required revision argument and is exact.
check.py and ruby-hook-probe.py remain byte-exact. All other copied files,
including provenance.json, PREPARATION_READY.json and old per-file .diff records,
are unchanged historical preparation-v1 evidence. Their old-head/hash assertions
have not been relabeled as current. REBINDING_READY.json owns the new file hashes.

The copied RECIPES.md retains its historical literal PREP directory as required
by the CONFIG-literal-only edit constraint. For its active v2 command skeleton,
root sets PREP to this configuration-acceptance-preparation-v2 directory and RUN
to a fresh owned results directory. The prepared root driver already selects
this v2 directory explicitly; it was read, not invoked or edited. Do not execute
the copied historical PREP=v1/RUN assignment. Every other recipe constraint
(normal substitutes, no-write-lock, persistent roots and intentional T3 offline
internals) remains unchanged.

No syntax, format, evaluation, build, runtime, network or acceptance check ran.
Root owns step9/inventory acceptance and the long driver. All application source
remains frozen; session OPEN; NO MIGRATIONS.
