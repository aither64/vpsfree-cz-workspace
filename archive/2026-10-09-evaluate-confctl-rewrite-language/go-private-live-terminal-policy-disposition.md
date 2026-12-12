# Live-terminal planning dispositions

Lead accepts architect0's three concrete recommendations for the new private
source design. These settle the planning boundary, not source/native/public
acceptance or execution. Original ownership and deliberate differences must
remain explicit in the complete brief and later tests/documentation.

1. Invocation-owned console: lazily open original /dev/tty O_RDWR with close-on-
exec. Preserve original ANY open-failure nil result and retry on each reached
Dimensions while unavailable; cache only a successful descriptor. No stdin/
stdout substitution or invented read-only/noctty policy. Reuse that descriptor
across group views in one invocation; close it exactly once only after all
owned views and resize callbacks quiesce. Retain startup/body primary over
final descriptor-close failure, return a sole close error. This is an accepted
resource/cache/lifetime/error difference from Ruby's retained cached console,
not native equivalence or a terminal mutation. Borrowed streams remain borrowed.

2. Family Columns: preserve exact original three-request ioctl order
5413/40087468/5468, the stdout-or-stdin-or-stderr successful short circuit and
whole-attempt SystemCallError scope; successful zero width ends that chain.
Then use original stderr tty/winsize policy, retaining only source EOPNOTSUPP
rescue, then exact finite COLUMNS/ANSICON/default80. Omit Readline/tput/stty
discovery/execution intentionally. No-winsize results, command effects/errors
and timing can differ where those providers would win; do not infer absence or
reuse Basic's narrower stdout/stderr query policy. Retain arbitrary source
integers and exact line-anchor/prefix/greedy scalar rules. Reuse an actual owning
scalar implementation where it fits after its exact reviewed handoff, without
duplicating a parser or silently generalizing a terminal API.

3. Resize: one invocation-owned subscription worker synchronously invokes the
actual callback; first callback error is published unchanged once to a capacity-
one channel, then dispatch ends. Release unregisters only this signal channel,
quiesces/joins owned work, does not drain the published error and never calls a
process-wide signal reset. Outer family composition must explicitly select/
observe this channel and check it before normal return. It is not a renderer/
Stop-only error, child-cancel trigger or guaranteed interruption of a blocking
borrowed operation. Cooperative observation/delivery/coalescing is an accepted
difference from Ruby main-stack trap delivery. The complete brief must name
each real family's observation points, body/Stop/cleanup error precedence and
the limits when borrowed work does not return. Those actual points and native
checks remain gates before enabling that family; no generic priority rule can
replace source-specific B1/GC/copy/build/health/SSH policies.

Logger: architect's actual raw-write/flush-before-reader source finding is
accepted as a design input. Specify the smallest private synchronous write-
through/subscription/quiescence owner around borrowed existing raw callbacks.
Do not certify existing void Engine.logText or silently swallow writer/flush/
reader failures. No file opener/tailer/replay/new logger framework. Actual
log.go/Process propagation and family binding belong to later explicit imp3
ownership, with exact interfaces/partial state/bytes and error policies reviewed.

New Basic0eb4fe5fe05d4af5ccc7d90e40d0e939815efd17 source is now frozen
SOURCE_READY, tree162f4d70f9ecb6dd5212129ca3817207c81c0537, on reviewed19f.
Its exact completion/delivery are supplied only as a committed source input;
independent review has not completed. Do not inspect WIP or certify native
mask/ppoll behavior from scripted source tests. Use it as a concrete reuse
candidate, and record the exact later reviewed dependency prerequisite if
needed. The family3c measurement review likewise remains active.

Only the sole new live-terminal design file is authorized for architect edits.
No source/native/TTY/signal/provider/test/build/host/clock/acquisition, portal/
state/artifact retry/registration/lifecycle/public operation follows this
disposition. Existing source/check/failure evidence remains exact. Session open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
