# Private Linux Basic committed-unit review

Final independent all-four High-risk review requested at
0eb4fe5fe05d4af5ccc7d90e40d0e939815efd17. Cover general,
architecture/repetition, scope/proportionality and risk/compatibility separately.
Overall High: borrowed descriptor/termios restoration, cancellation, syscall
ABI and operator-visible sizing/encoding behavior. This is source review before
native checks, no public C/CLI/default/package/whole-product readiness.

Session2026-10-09-evaluate-confctl-rewrite-language,
workspace/home/aither/workspace/ai/vpsfree.cz. Main root
worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl,
branch2026-10-09-evaluate-confctl-rewrite-language. Exact clean
head0eb4fe5fe05d4af5ccc7d90e40d0e939815efd17,
tree162f4d70f9ecb6dd5212129ca3817207c81c0537,
sole parent19f531f583b093764397c03f0c01a714779f56c7. Exactly two NEW
regular0644 files internal/core/pager_basic_linux.go/test,1088 additions,
all657 inherited entries unchanged, final659.

Read plan/state, COMPLETE go-pager-basic-adapter-design.md36613B/
b13b6dd99e9e4eada5b24fbdd9cccedbd961872f4ce54e54fa119c78346e4fa4,
its full acceptance, go-comparison-core-design.md/acceptance, complete prepared
go-comparison-basic-linux-source-assignment.md and activating delivery. Read
go-comparison-process-review.md/disposition and earlier C-P/C-R/C-G/C-A direct
acceptances with limits. Apply mandatory-change-review SKILL and all four full
lane references plus full applicable workspace/local procedure/documentation/
handoff guidance. Inspect actual original Basic/tty-screen/io-console source,
released C-P owners and immutable Process/SSH/Compare/input consumers.

The capability constructs actual ui.NewBasicPager/WrapBasic with original
stdin/stdout/stderr and the SAME retained bufio.Reader. Reached size samples
accepted stdout winsize, then stderr tty/winsize, source env/ANSICON/default;
two constructor samples and arbitrary signed/huge rows/positive columns.
Accepted optional Readline/tput/stty/foreign-request omission and Basic encoding
policy stay explicit. Key saves original fd0 state, acquires wake pipe before
raw application, applies accepted explicit raw mask, consumes one validUTF8
character preserving buffered suffix, stops/joins notifier, guards identity,
restores saved state and closes only owned endpoints. No competing reader,
borrowed close/nonblocking mutation, devtty substitute, terminal group/session/
signal owner, key deadline or copied cursor/wrapper. Exact source restored
errors retain presentation priority and diagnostic read/context identities.
Actual native syscall/ABI/descriptor/mask behavior is implemented but unexecuted.

Inspect private Basic operations/proportionality and actual SyscallConn.Control,
Fstat/ioctl/two-fd ppoll layouts. Source tests check current layout/masks and
scripted traces; do not certify aarch64/native portability, Linux descriptor/
readiness/timing, installed io-console cfmakeraw or host terminal behavior.
Consumer search must establish public Compare callbacks remain unbound.
Any newly found source defect inside accepted contract is a finding, not an
excuse from native test deferral.

Owner R=/tmp/2026-10-09-evaluate-confctl-rewrite-language-comparison-basic-linux-implementer3-v1.
Read COMPLETE completion.md SHA256
8e74d07b6dc57ba47ac717880008f99b71fba201f98501fe2462df3cc520d2b1,
delivery.json SHA256
df1c2e7d4c8ef91f942b1f352711b9628211fb43a6c8d58c4d08268a062ec4e2,
native-checks.json, native-source-boundary.json, all source/tests/check/guard/
failure/history receipts. evidence/go-comparison-basic-linux-source-lead-binding-v1.json
matches1529 artifacts/11729253B (SHA256SUMS
3d1e0e09a449e082fbd052274d3ce5e98723982c9ef3aabac3945a74f0b56f87),
prior C-PROCESS1516 artifacts/11531773B exact,659 disk/type/full permission/
hash/blob/tree/stage rows and657 protected, two checked-source files and
controls. Owner14 imported dependencies and24 hook/common-config/trust/provider
guards remain explicit. Raw before/staged/final index copies are distinct;
stage-*.bin are tuple projections, not raw-index equality. Ref observations
do not certify every other canonical ref globally unchanged.

Recorded quick native0 checks: corrected12-test Basic prefix package0.051s/
tool3.982040269s; final core44 top-level tests package0.266s/tool1.043382097s
(12 Basic,27 comparison,3 pure SSH,2 confirmation); unchanged UI32 tests
package0.015s/tool1.165837880s. Affected core/ui vet0, exact two-file gofmt-l
empty0, staged/unit/assignment/fullbbde whitespace0. Ordinary bundle exec
commit-F0/3.815215748s, Nixfmt/message hooksOK, Bundler constant warnings
retained. Declared Go1.26.5/local/defaultCGO1/CC fieldgcc/current lock/cache;
selected inherited env is not hermetic-network proof. Inspect argv/CWD/DEVNULL/
full separate stdout/stderr/status, no reviewer check replay.

First fixture attempt stalled: during-raw-set script used len(sets)==0 while
returning EINTR without recording the attempt; cancellation ended initial set,
but mandatory background restoration hit that same callback forever. Corrected
one-shot fixture permits required restoration. Initial source-attempt-1/partial
stdout/stderr/stalled-check.json remain exact; tool session43348 interrupted130
(69b42c), runner completion native/package/outer receipt absent and not fabricated.
Two exact-own-PID stop guards refused1 before any signal with transport-only
OS-stream limits. Later harness30s timeout bounds tests, not production key
behavior. Absent commit_linux path search2 is a separate read failure. No native
signal/child/TTY test inferred from interrupting an owned authoring runner. No
historical Expected/normalizer/capture rewrite or learned weakened oracle.

Current full-index binary unit37467B/
23e9f7b15b465e72d2aa6e7128597af7d8c2fc0de142c37247b4b828ad9fbd9f,
inverse37475B/68c612775081cdedf07807bfb6f0ee23cff8b4b256065c1e3b8e5784af078c12;
full714832B/71c1e8ed0c26b77ad16fa4c7830f69a988c596a70b424ca57b21aab9ae1ec07a,
inverse715120B/b244b00afa6929509799e553ae1b51758f2e82066674add9e2ff165acf7005cf.
Read complete raw chronological headers/messages/path/stat/final context for
bbde13f86ff6dae3f63c3b4de7ad5446a2907851..HEAD, ELEVEN capabilities:
9f7e5ee R1,d2b276d R2,4ce362f SSH,707c563 reader,ac2afe1 mirror,
319315e resolver,916def5 corrected pager,53c0845 JSON,1dd4e02 corrected C-A,
19f531f process,0eb4fe5 Basic. Full67 paths/15536 additions/160 deletions.
Ten predecessor capabilities previously independently reviewed; reuse those
conclusions only after unchanged inherited source is proved. Independently
conclude new source/support bundle, obsolete/fixup/transitional history,
repeated dependency/channel/input/pin/generated streams and migration
lineage/provenance; state no migrations if empty. No source/ancestor rewrite
selected here. Pre-bbde and final assembled rewrite are separate gates.

New private resource/scalar/error/native-boundary comments are owning docs;
public comparison sizing/encoding/cancellation/prose and package runtimeShell/
notice integration remain future main ownership. No persistent schema/protocol/
default/fleet conversion or coordinated upgrade. Rollback cannot retract output/
keys/query/cache effects or guarantee saved-state restoration after SIGKILL/
hostile fd mutation. Runtime original/input/PTY/ppoll/EINTR/mask/restore/child/
package/mixed/module/race/public C then B1/final assembly gates remain.

Select lowest free reviewer1 while reviewer0 owns unrelated prompt review;
also retain the independent C-PROCESS reviewer for this dependent native source.
Saved Astra/xhigh/read_only/review/current/native/live verified, no overrides/
fallback/nested delegation. Report separate lane findings/source/severity,
history and evidence limits. Read-only inspection only, no studied tests/Go/
Ruby/native/provider/clock/TTY/signal/network/child or source/index/ref/evidence/
tracking/portal mutation. Other-owner WIP/I2/I3/held79393 excluded. I2blocked,
full47unaccepted/full29notready, session open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
