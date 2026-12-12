# Model-profile review reconciliation

Reviewer /root/final_review (Astra/xhigh) found two Blocking issues in e1c16c2:
metadata independently advertised question/clock tools, and Responses Lite broke
the native tool-exposure contract. Both are corrected in c9aa6dc. The derived
Luna catalog now changes exactly3 fields from its original metadata: direct
tool_mode, empty experimental_supported_tools, false use_responses_lite. This
retains the original standard Responses wire shape, top-level tools: [] and no
additional_tools input role. All remaining metadata stays original. The semantic
unit test binds this derivation and the exact model/catalog pair. Hash1798846...
is shared by client/runtime/native fixture and docs. No ordinary catalog changes.

The existing shared-client native hostile-dispatch suite can now run Luna with
explicit CODEX_EPHEMERAL_TEST_MODEL and immutable CODEX_EPHEMERAL_TEST_CATALOG.
Default invocation still exercises GPT-5.5. Both native fixture binaries compile;
focused client tests passed2.234s. Both native suites will run in a disposable
NixOS VM with exact binary/source/profile identities, synthetic credentials and
confined egress. Namespace ownership control precedes native dispatch checks.
No long checks started while these findings remain under reconciliation.

No new abstraction or production route; only explicit profile selection in the
existing test harness. All corrections folded into their owning unmerged commits
and consumer pins consolidated. Review affected lanes for the final supported
profile and native coverage before package/native/live verification.

## Corrected final inventory

codex-web: 5f15b9293f9b1eef7469a34d7b2044c743160283..c9aa6dc2f8cd6e80eeb711a3f9c569e08b7b2016
c9aa6dc2f8cd6e80eeb711a3f9c569e08b7b2016 codex: support tool-free Luna utility turns

dev-workspace: ba8669b14536f72b559abc912bba8eac430111e4..4716a412edcd65c1566ebe2dc7d39f57fdf2f686
b9eb142a6e7779a24e132e42d34beb52f43b48cd portal: generate concise task-oriented session names
1853beb29e58db967553a52fa0895ba116e20386 portal: preserve requests when automatic naming fails
4716a412edcd65c1566ebe2dc7d39f57fdf2f686 portal: use a supported tool-free naming model

workspace: e9202f88e94cf5dddd86174df5388fa015a74245..0bc74695f42642986c9e46d4d687ffde91cab9a6
0bc74695f42642986c9e46d4d687ffde91cab9a6 workspace: select recoverable session naming runtime

vpsfree-cz-configuration: 661236f0b2cdebecafeaa0dd50bccc8634f898b2..deef06eb9fd3d72cbcc298597ae969d417efa8a7
deef06eb9fd3d72cbcc298597ae969d417efa8a7 inputs: set devWorkspace to 4716a412


Catalog now has3 metadata corrections (including use_responses_lite=false),
SHA2561798846a6ac93cd8ec89facc13a0b3d344d9dab9d0182da53862e098a275216b,
size62843 bytes. Native hostile-dispatch fixture selects Luna explicitly while
its default remains GPT-5.5. Exact source inventory and patch-equivalent consumer
pin consolidation remain as above; no migrations. Quick client2.234s/runtime
15.242s passed, both tagged fixtures compile, deployment contract passed.
Please assess all affected lanes of this final profile and native coverage.
