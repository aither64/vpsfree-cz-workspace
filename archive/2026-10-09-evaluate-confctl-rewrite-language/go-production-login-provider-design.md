# B1-L correction: libc login with the original USER fallback

This is the current B1-L recommendation. It supersedes the provider, runner,
framing, package-binding and source-unavailability conclusions in the complete
historical release retained below. Lead has selected the actual Ruby behavior:
getlogin(), then getenv("USER") only on null, including a present empty USER.
Lead has not yet selected a cgo implementation or any provider execution.

Recommend one small in-process Linux+cgo provider, using the declared libc.
Do not implement the former logname candidate, its absolute-program linker
binding, borrowed-stdin capture extension or final-LF decoder for B1-L.
The separate B1-P stream seam still belongs to the core owner for its real
Nix/process consumers. No second runner, child provider, fallback-program
chain, login framework, persistence change or public API is needed.

The old 30570-byte release remains byte-for-byte at the end of this file,
SHA256 4b7e0b2579f17a37f62d7b7be80efb99e1cc6ffc80a2098173ee8dfcfff79b0c.
That suffix is historical evidence, not an implementation brief. This exact
prefix is the complete insertion delta; removing only the prefix restores
the original literal. Release reporting binds prefix length/hash, final
length/hash/mode and the inverse check without a second artifact.

## Actual source finding and selected semantic contract

Parent's separate fixed-source acquisition receipt is
[evidence/go-b1-login-fixed-source-acquisition-v1.json](evidence/go-b1-login-fixed-source-acquisition-v1.json),
regular0644/7032B, SHA256
2cce94b11c5fe46bbf97e83ef67a129904400a47eb2c0d071bdd7225ae39daf5.
It records normal Nix fixed-output cache substitution, native0,
1.9475195724517107 seconds, and exact archive/member identities. It is not
a package build, provider run or proof of installed configuration. The earlier
urllib DNS failure and its request/traceback remain unchanged; this separate
parent operation does not make that failure successful.

The actual root-followed provider remains nixpkgs_2,
revision 8b8c811c7c2541c30382c5de7ed26be055569c60,
narHash sha256-CiOTEjmwAmG2AWnaIno9YaCJJmpca2FXPhMAsnrolCg=,
ordinary recipe root /nix/store/67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source.
The root follows [vpsadminos,nixpkgs]; the unrelated e4bae/Kell input is
not selected. Recipe/patch identities are retained in the historical suffix.

| Complete supplied source | Bytes | SHA256 |
| --- | ---: | --- |
| Ruby3.4.9 ext/etc/etc.c | 31600 | 132268884a119f8ef110f7f3f6d61925f99c587518362645ca1739084139c6a8 |
| coreutils9.11 src/logname.c | 2162 | 96414dbf26c345c4d1bd2c4dd8ead7f12cccefc1cd50b23d4220b24978212c60 |
| coreutils9.11 lib/getlogin.c | 4057 | 77aac05734caedcb0759216544c33e38056e5c7c91a68542eab6b719c80d5723 |

These are the unexecuted complete files supplied under
/tmp/2026-10-09-evaluate-confctl-rewrite-language-b1-login-fixed-sources-v1.
Their exact archives were also byte-bound:

- /nix/store/h459yblgc82az0vy3brjh5wc1452f8fw-ruby-3.4.9.tar.gz:
  regular0444/22456968B,
  SHA256 7bb4d4f5e807cc27251d14d9d6086d182c5b25875191e44ab15b709cd7a7dd9c.
- /nix/store/p59cz49l5faa67c72wxdql3jfj9gy2fn-coreutils-9.11.tar.xz:
  regular0444/6562420B,
  SHA256 394024eda0a5955217ceda9cd1201e65dc8fa3aa29c2951135a49521d57c3cc3.

Ruby's entire etc_getlogin function is lines114–136, zero-based bytes
[2190,2599), of the supplied etc.c. Its decisive literal is:

~~~c
#ifdef HAVE_GETLOGIN
    login = getlogin();
    if (!login) login = getenv("USER");
#else
    login = getenv("USER");
#endif

    if (login) {
#ifdef _WIN32
        rb_encoding *extenc = rb_utf8_encoding();
#else
        rb_encoding *extenc = rb_locale_encoding();
#endif
        return rb_external_str_new_with_enc(login, strlen(login), extenc);
    }

    return Qnil;
~~~

The source defines RUBY_ETC_VERSION "1.4.6"; Init_etc labels getlogin among
the non-Ractor-safe functions. The archive's complete ext/etc/extconf.rb
(1949B, SHA256 58c1c20924ca1f066ed51fe09d662d4fc494c5275f9901f3ce8bbeb81cab9114)
calls have_func("getlogin") before create_makefile("etc"). The complete
ext/etc/etc.gemspec (1221B,
SHA256 0c3bb18bf5920ec38470e7b1555fda20daceb9c678a38bb2990ab4a673eba517)
takes its version from etc.c and names that extension. These establish the
source/configuration route, not the installed HAVE_GETLOGIN result or loaded
gem. The declared Ruby recipe patches do not change this function.

The counterexample is source-established: if libc returns null and USER is
"fixture-user", Ruby returns that value; if USER is present empty, Ruby
returns an empty string. Bare GNU logname instead errors when its getlogin
returns null. Its source expressly says POSIX "prohibits using a fallback
technique." A nonempty libc result wins over any USER; a nonnull empty libc
result also wins. errno from a null getlogin is not promoted to a Ruby error
before checking USER.

Do not emulate GNU's bundled getlogin replacement. Its Linux branch can
read audit loginuid, utmp/tty information and passwd/tty ownership. Actual
replacement selection is unestablished. The complete m4/getlogin.m4
(2245B, SHA256 d9999d16ca4d3cd0db681afc39749509f9f5fcf08fd3f5b53df1e71f99452a5b)
tests for a libc function and can select REPLACE_GETLOGIN; it specifically
tests musl's LOGNAME behavior. The relevant conditional declarations in
lib/unistd.in.h (85626B,
SHA256 84afde58e1d5c11b904fe81a242515b7505bc5e31040effd5ac8bd6f51d3c2e1)
map to rpl_getlogin when configured to do so. No lib/getlogin_r.c exists in
this exact archive. Those facts make logname a poor substitute; they do not
license copying its audit/UID/NSS logic into Confctl.

"Do not add LOGNAME" means no independent application fallback. Calling the
same supported libc must retain that libc's own behavior; this brief does
not override it to manufacture a stronger identity policy. Likewise there
is no os/user.Current, UID, getent, login shell or environment normalization.
The prior no-USER restriction in the accepted core/retention documents is
superseded for this provider by lead's later source disposition; those
documents remain untouched.

## Small primary provider and owner boundaries

The startable proposal is one private core unit after lead accepts this
recommendation and assigns the exclusive owner. Use imp3's actual accepted
reader/core handoff, not active WIP or an overwrite from observed707.

| Files/interfaces | Scope and owner |
| --- | --- |
| NEW internal/core/build_login_linux_cgo.go | imp3: private productionBuildLogin() (*string, error), build tag linux && cgo, one owned mutex, C call/copy/free. |
| NEW internal/core/build_login_libc.h | imp3: tiny static helper shared by the cgo preamble and a finite test fixture; system getlogin/getenv and an owned copy only. No installed helper binary. |
| NEW internal/core/build_login_unavailable.go | imp3: same private function for linux && !cgo, returns an explicit provider-unavailable error only when called. It must not return USER-only or silently accept a nil login. |
| NEW internal/core/build_login_test.go | imp3: scripted lazy roots/persistence composition against the existing build dependency and Writer boundaries; no native lookup during ordinary unit tests. |
| NEW internal/core/testdata/build-login-native/fixture.c | imp3: bounded deterministic C fixture for the exact helper, with fixture-only substitutions; used only in the separately selected native check tier. |
| Existing private B1 adapter's buildDeps/login/root closure | Later exclusive integration: assign Login func() (*string,error) to productionBuildLogin; call it at each existing root demand. No registry/CLI leaf or generation change in the provider unit. |
| experiments/confctl-go/package.nix and actual successor normal Go package | Later explicitly assigned package owner: retain declared builder/cgo/libc and validate the compiled binding. No logname path/ldflag/wrapper dependency. No package file is assigned or edited by this design. |

The exact new-file list is a proposal to check against the eventual handoff;
if an equivalent private provider file already exists, adapt that owned file
instead of creating duplicate functions. Non-Linux support is not added:
the observed flake declares x86_64-linux and aarch64-linux, and existing core
already has Linux-specific process ownership. The !cgo form keeps unrelated
Linux source-only families testable without silently changing login semantics.
A !cgo artifact is not a production generation-root implementation.

Keep the C helper small and explicit:

~~~c
/* 1 = present owned string; 0 = absent; -1 = allocation failure. */
static int confctl_login_copy(char **out);
~~~

It initializes *out to NULL, calls getlogin() exactly once, and only if that
pointer is NULL calls getenv("USER") exactly once. A NULL final pointer
returns0. Otherwise malloc(strlen(value)+1), copy the complete NUL-terminated
string, put the owned pointer in *out and return1. A failed allocation returns
-1; it is an infrastructure error, not another opportunity to look up a name.
The binding calls no getlogin_r and has no size-guess/retry loop. Standard
unistd.h/stdlib.h/string.h supply the declarations; no gnulib header or source
is imported. Do not set HAVE_GETLOGIN artificially from cgo availability.

productionBuildLogin serializes this owned call with one private sync.Mutex,
copies the owned C value immediately into a Go string, and always frees the
owned allocation before returning. A NULL lookup returns (nil,nil). A
nonnull empty string returns a nonnil pointer to "". Allocation failure or
unsupported binding returns (nil,error). getlogin errno is deliberately not
used to replace the fallback result. No C/static/environment pointer escapes
to Writer or survives the call. The C allocation/copy protects the returned
value from later owned lookups; the mutex prevents overlapping owned getlogin
calls from racing over libc's static storage. This is not a promise to
synchronize arbitrary foreign calls in the process.

Use actual C getenv("USER"), not an eager Go os.Environ snapshot or
os.Getenv's absent/empty collapse. The source makes this lookup at the demand.
Observed707 has no production os.Setenv/Unsetenv/Clearenv/syscall.Setenv call;
the eventual handoff must retain that stable-environment assumption while
this provider runs. Tests that change environment run in isolated fixture
processes, never parallel mutation of the application/test process. Do not
grow a process-wide environment mutation framework. If a later actual
consumer mutates libc environment concurrently, stop that integration and
resolve the concrete owner conflict; the private mutex cannot synchronize
unrelated code.

Raw bytes are significant. Do not trim LF, CR, whitespace or NUL-terminated
prefix bytes; do not require nonempty/UTF-8/account-name syntax, sanitize
slashes, resolve an account or substitute another login. A literal final LF
in USER is part of the string. Both C strings stop at their first NUL, as
Ruby's strlen does. Encoding/default-internal limitations below remain
explicit; this is not a new transcoding layer.

This primary call runs in the Confctl process. It does not spawn, wait, set
cmd.Dir/cmd.Env, route through Process, create logs/streams or choose a
provider argv. The original process's fd0, controlling-terminal/session and
libc-visible environment remain in place. No borrowed *os.File parameter,
dup/reopen/close/seek/terminal handoff or synthetic fd0 is needed. Go's
injected request stdin is not a replacement for OS fd0. No new LockOSThread
policy is inferred from the existing inherited-Git implementation.

There is no helper deadline, retry, poller, cancellation goroutine or signal
target. The call is synchronous; libc may have native latency that this Go
context cannot interrupt safely. The existing adapter must preserve its
established cancellation boundaries without adding an eager login call.
If context is already canceled at an existing boundary, its normal
cancellation result prevents the next mutation. Do not add a provider-local
post-call cancellation rule that moves an existing root effect, or abandon a
native call in a goroutine. Native cancellation/terminal equivalence is a
later observed limit, not established by this source plan.

## Configured platform and package consequences

In the exact ordinary nixpkgs recipe root, all-packages.nix lines7311–7325
select go_1_26 and buildGo126Module. The complete module.nix and compiler
recipe were read:

| Recipe | Bytes | SHA256 |
| --- | ---: | --- |
| pkgs/build-support/go/module.nix | 13886 | 8f3c0fb1aebd296467431fcecaee03db562614b7d8f62f8f9c29184c4c699a8f |
| pkgs/development/compilers/go/1.26.nix | 6447 | 784dc3ed952c3497706ff7d4da342a64a421f99193bff250ab34ca7da80c7ed0 |

module.nix uses ordinary stdenv, GOTOOLCHAIN=local and
CGO_ENABLED = args.env.CGO_ENABLED or go.CGO_ENABLED. The Go1.26.5 recipe
sets cgo to1 except Wasi and big-endian Power64, and supplies the declared
libc/target compiler through its normal platform route. Neither exception is
a declared Confctl Linux platform. Observed707's experimental package uses
pkgs.buildGoModule with no cgo override; go.mod remains floor1.23 and
vendorHash=null. This is recipe support for a narrow cgo proposal, not a
claim that the installed compiler/build/libc has been executed or admitted.

Do not change compiler pin, module floor, vendorHash, flake lock, CGO defaults,
libc, cross-toolchain or normal helper closures to obtain a result. No Go
third-party module or coreutils/logname runtime binding is required. The Go
binary now directly references libc for this capability; actual resulting
linkage/closure must be checked, even if other dependencies already make
libc reachable. Do not promise a standalone static or musl binary. Keep the
existing getent wrapper and B1-P process seam with their actual owners.

Smallest package work after handoff: preserve the current source package
composition, record the actual inherited cgo/target-libc choice in its test
and capability prose, and add only a focused package check if one is needed.
Do not invent an ldflag or add pkgs.coreutils just for login. The normal
default package/tool switch is a later completion unit, not part of B1-L.

The extconf probe must be reconciled with the actual selected Ruby build.
If HAVE_GETLOGIN is true on the compared Linux provider, this proposal follows
its getlogin->USER route. If the supported original was actually compiled
without HAVE_GETLOGIN, it takes USER directly; blindly calling libc first
could change its namespace. That is a concrete configured-branch gate, not
permission to silently equate !cgo with !HAVE_GETLOGIN. Report the actual
branch to lead before public roots. No alternate backend, feature probe or
USER-only fallback program is selected here.

Ruby also calls rb_external_str_new_with_enc with rb_locale_encoding.
The supplied etc source establishes that call but not all downstream
transcoding/default-internal behavior. The proposed provider returns bytes
and does not emulate Ruby's string-encoding runtime. Finite original checks
must record locale, default external/internal encoding and actual returned
bytes for the supported ordinary invocation. Nondefault RUBYOPT/-E/internal
encoding, malformed multibyte names or a differing libc are not certified
equivalent. Do not silently narrow accepted ordinary names or normalize a
mismatch; route a concrete discrepancy before enabling the affected domain.
No further source acquisition or broad encoding/ABI investigation is selected.

## Lazy roots, persisted compatibility and partial effects

Reuse e813d3d445cb47d00ca90757ce4991374b056216's ComputeRootIdentity and
Writer; RT1 3d3a0027459489e7efc2d3b99c0e46de888054a7 owns Remove.
Their source remains frozen. The existing roots.go comment says the root
owner does not substitute USER when Etc.getlogin is absent: that remains
true of ComputeRootIdentity itself. The adapter now supplies the actual
Etc-equivalent result, including the source-owned fallback. No generation
API/comment rewrite is required to implement this boundary.

Capture the invocation's existing physical configuration root exactly as
specified in [the accepted core design](go-build-core-adapter-design.md).
At every existing Writer roots() demand: call Login; propagate a genuine
provider error; otherwise pass the nullable result to
generation.ComputeRootIdentity(fixedConfigurationRoot, login), then return
its Directory. Nil triggers the existing missing-login error; empty reaches
the existing root calculation as an empty component. No preflight, cache,
constructor validation, username conversion, root namespace change, extra
time sample or root-directory creation is inserted here.

| Reached source operation | Required login timing/effect |
| --- | --- |
| Read/list/select, empty work, reuse plus SetCurrent | No login calls. |
| New Save | Existing generation mkdir; toplevel, rollback and ordered-input links; JSON open/write/close; then roots. |
| Add one root | Login/identity before mkdir, then login/identity again before the link. |
| Successful Save with K input roles | 2*(2+K) calls, toplevel then auto_rollback then input roles in their source order. Save success precedes SetCurrent. |
| Remove one root | One login/identity before unlink, even when reached ENOENT is ignored. |
| Successful Remove with K roles | 2+K root calls/unlinks before local links/files/directory deletion. |
| A later call fails or returns nil | Retain every prior mkdir/write/link/unlink; stop at that demand, without automatic current repair. |

The accepted typed malformed-rollback exception, same-second failure
behavior, one build clock, source JSON ordering/format and RT1 first-error
rules remain unchanged. The two GC progress corrections and accepted worker
policy remain unchanged. Reader/R2/B1b/ordered-JSON prerequisites remain
frozen; observed707 is not an accepted reader handoff.

For equal nullable login results and supported checkout paths, no new
persistent format or coordinated upgrade is introduced. Existing old/new
records keep the established layout and namespace. Moving the physical
checkout still changes its hash namespace. USER changes now have their
actual source effect when libc returns null; no namespace migration is
performed. Reverting software cannot recreate deleted contents or repair
partial roots/current state. Recovery requires inspecting the actual retained
effect prefix before any separately selected retry; there is no automatic
root repair, transaction or rollback claim.

## Finite checks and later provider comparison

Nothing in this section has run. Lead first selects the provider design and
source owner. Quick checks use the actual committed handoff, followed by
affected independent review; longer/uncertain native/package checks use the
ordinary fresh watcher policy. They never require a real generation/root write.

Quick Go checks in the later source unit use injected Login and explicit
private root mapping. They must not call productionBuildLogin just because
cgo happens to be enabled in a developer's shell.

- Scripted nullable-value/error tests: nonempty, empty, nil and provider error
  reach the existing ComputeRootIdentity at the correct point; nil has no
  configuration resolution effect after the existing missing-login refusal.
  Arbitrary byte/newline strings are neither stripped nor reinterpreted.
- Actual Writer/Remove disposable composition with 0/1/2 input roles:
  successful demand counts4/6/8 and2/3/4 respectively; vary login result on
  successive demands to catch caching. Failure/nil on demand2 retains the
  reached mkdir and earlier record effects, and later removal failure retains
  earlier unlinks. Compare entire private tree membership, literal links,
  file bytes/modes and current-link state, not only error strings.
- Reuse/SetCurrent, empty selection, early constructor/Save/JSON-close
  failures have zero unnecessary demands. An absent removal root still
  demands login before ignored ENOENT. Moved-checkout/physical-alias identity
  uses existing generation tests and no production root.
- Ordinary Process/test-connection/SSH/inherited-Git behavior remains intact;
  this unit changes none of their implementation or ownership. Linux !cgo
  tests explicitly demonstrate lazy unavailable failure and unrelated private
  functionality, not USER-only substitution.
- Focused core/generation tests, vet and formatting at the assigned commit;
  no synthetic native success or full29 acceptance is inferred.

A finite deterministic native fixture can exercise the one production C
helper without real getlogin, environment or host reads. Its source includes
the same header with fixture-only getlogin/getenv aliases after normal system
declarations. It supplies private static strings, records calls and returns
NULL/present values. It is not linked into the shipped binary and introduces
no runtime selector or exported testing API. The fixture verifies this table,
owned-copy independence after input-buffer changes, correct NUL termination
and clean freeing. No huge allocations or resource exhaustion test is needed.

| Stub getlogin result | USER fixture | Result | Ordered calls |
| --- | --- | --- | --- |
| "libc-user" | "env-user" | present "libc-user" | getlogin only |
| present "" | "env-user" | present "" | getlogin only |
| NULL (any errno) | "env-user" | present "env-user" | getlogin, getenv("USER") |
| NULL | present "" | present "" | getlogin, getenv("USER") |
| NULL | absent | absent/nil | getlogin, getenv("USER") |
| NULL | "a\\nb\\n" as actual LF bytes | identical bytes including last LF | getlogin, getenv("USER") |
| NULL | absent, LOGNAME otherwise populated | absent/nil | never an independent LOGNAME read |

Compilation/execution of this bounded fixture is a later selected native
check, not an action authorized here. Passing it proves the local selection/
copy logic only; it does not establish installed libc/Ruby/accounting behavior.

After committed affected review, separately bind the actual original Ruby
executable, loaded Etc/default-gem and HAVE_GETLOGIN configuration, candidate
Go package, target libc/linkage and cgo selection. No ambient replacement
program. In a separately selected disposable fixture, compare the actual
Etc result and productionBuildLogin alone, never GCRoot.add/remove, Writer,
GC or a public mutating leaf.

Use the historical Ruby tagged-value payload verbatim with literal argv
[absoluteRuby,"-e",literalPayload]. A private Go test helper, built from the
same core/package, calls productionBuildLogin and writes the same nil/string,
decimal byte-count and exact raw bytes framing. It is not an installed public
command or another implementation. Native call errors have nonzero fixture
status and separate diagnostic stderr; nil and empty remain different
successful provider observations. There is no trailing-LF removal on the
value. Bind literal argv, CWD, nonsecret env, source/binary/package identities,
OS fd0 kind/session fixture, complete separate streams, status/signal and
start/wait failures. Do not use JSON UTF-8 replacement or whitespace normalizers.

Finite runtime nominations, each requiring an actually suitable disposable
fixture and explicit selection:

| Cells | Resources/input | Question and limit |
| --- | --- | --- |
| L1 | Guest with source-supported login accounting and controlling terminal/fd0 | Compare ordinary actual login; TTY allocation alone is insufficient. |
| L2/L3 | Same guest/session, fd0 pipe then private regular file | Compare libc/session/fd0 dependence without replacing the application's fd0. |
| L4 | PTY with no accounting entry | Observe result; do not assume getlogin must fail solely from missing utmp. |
| L5 | No-login fixture, USER/LOGNAME absent | Compare nil versus actual libc result. Require a verified null-getlogin fixture before labeling fallback coverage. |
| L6 | Same fixture, USER=fixture-user, LOGNAME=other-user | Confirm actual USER fallback on null and no application LOGNAME precedence. |
| L7a/L7b | USER present empty; then USER absent with LOGNAME only | Confirm presence versus absence under the actual selected libc. |
| L8 | Private USER with ordinary non-ASCII UTF-8 bytes under declared locale | Compare Ruby encoding metadata/raw bytes with Go; no universal locale claim. |

Keep inherited accounting/session stable between original/new observations.
Do not create or edit workstation utmp/wtmp/loginuid/NSS/passwd/PAM, change
accounts/terminal ownership, or write production roots. If an appropriate
disposable guest is unavailable, keep the affected native cell pending and
continue ordinary source/private work. Pipe/file cases alone cannot prove
TTY behavior; x86_64 results do not certify aarch64. The first unexpected
status, framing/configuration difference or semantic mismatch stops that
selected comparison with raw data retained: no retry, substitute provider,
environment repair or learned golden.

The package check separately records actual libc reference/loader/closure,
no Ruby dependency added by this provider, and unchanged declared tools.
It does not infer libc equivalence from compilation. Review/natively observed
login gates, actual Nix/package/mixed persistence and terminal/cancellation
gates remain distinct. C-before-public-B1-U and the exclusive core handoff
remain in force; this source unit enables no public root writes.

## Decision to lead, project prose and exact release boundary

Recommend accepting the Linux+cgo primary above, with Ruby's actual USER
fallback already selected. The only source-proven counterexample against
the earlier candidate is now resolved at policy level by preserving Ruby;
bare logname remains withdrawn. Implementation still needs lead selection
of this cgo approach, the exclusive imp3 handoff and later explicit package
ownership. Configured HAVE_GETLOGIN, actual libc/linkage and supported
encoding/native comparisons are finite later acceptance gates, not a demand
for another acquisition census or a reason to stop other Go families.

When implemented, the owning experiments/confctl-go/README.md should explain
the declared Linux+cgo prerequisite, nil/empty distinction, source USER
fallback and lazy failure behavior. Eventual public build/generation prose
must explain fixed-checkout namespace, late partial effects and recovery.
Lead retains its main writing pass. Do not claim a USER-independent identity
or an arbitrary static/no-cgo portable package. No project prose is edited now.

This amendment changes only this already released design. No state/plan,
portal, held/current other design, source, fixtures/Expected/captures, process
ownership, roster/settings, package pin or lifecycle action is selected.
handle79393 remains excluded. Full-Go completion stays active; session open.

The required documentation/handoff skills and applicable workspace/local
guidance were fully read or unchanged full-byte confirmed. Tracking-CWD
dev-session current returns the exact bound slug/native0; both DEV_SESSION
variables are absent, and live roster67 retains root
01a12199-96b2-7773-8d2a-4f54a78c7f6e, architect0 thread
01a12199-9e12-7fb2-9ffa-9bfff18c2b53, Astra/xhigh/design/workspace_write.
A workspace-root current query reported no session; using the instructed
tracking CWD resolved it before session access. No identity/settings change
was made.

Release uses exclusive nonblocking file locking, O_NOFOLLOW, full original
literal/regular0644/single-link/identity checks before replacement, full
literal readback afterward, and unchanged finite guards. O_EXCL creation
was used for the original release; this authorized amendment updates the
existing inode, so it does not pretend the path is absent or create a second
artifact. Preserve the exact old suffix. The inverse nomination removes only
the reported prefix after verifying this release and the embedded original
hash; it restores the original bytes/mode, not timestamps, and is not executed.

The49 original finite controls remain protected; the newly supplied receipt,
three complete sources and two Go recipes add six full-byte/metadata controls.
The two complete archives add hash/metadata controls. No parent-mutable
state/plan/portal or other-owner WIP was read for a guard. Release reports
actual verification results separately, without a self-referential file hash.

Stable portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/

---

## Historical release retained verbatim; superseded B1-L candidate

Everything after the following marker is the complete original30570B release,
retained for provenance and exact restoration only. Its unavailable-source,
no-USER, logname, runner/fd0-capture, final-LF and next-assignment recommendations
are superseded by the current correction above. Its historical observations
and original release receipt are not rewritten.

<!-- BEGIN ORIGINAL B1-L 30570B SHA256 4b7e0b2579f17a37f62d7b7be80efb99e1cc6ffc80a2098173ee8dfcfff79b0c -->
# B1-L: production login provider and inherited-input capture

B1-L is the narrow package/core prerequisite for production generation roots.
This brief makes its runner seam, fixed provider binding, lazy call order and
finite checks assignable. It does not enable build, removal, rotation or
production root writes. Lead disposition precedes affected implementation;
imp3 retains exclusive core ownership after its reader handoff. The package
prerequisite needs a separately named owner.

The exact package recipes are now read. The selected Ruby Etc and
coreutils/gnulib function bodies are still unavailable in the authorized
ordinary source locations. **Provider equivalence is not established.** The
possible Ruby-internal USER fallback remains an unverified hypothesis, not an
accepted exception or permission to add a fallback. Scripted private B1 work
can proceed independently once assigned; public roots wait for this precise
semantic gate. Full Go rewrite completion remains the goal.

## Reused contracts and source limits

The accepted [B1 core adapter design](go-build-core-adapter-design.md) was read
in full: regular0644,37257B,
SHA256 f71e328b5068f3abb39c423d0f9b3213bd87a2eaf0a97412ab24ea705c586543.
The [retention design](go-generation-retention-design.md) was read in full:
regular0644,34051B,
SHA256 7270a4c3cdb6cba64e5d24d99ec56872a96b556ae6ae2055a7d772efd7285ff7.
Both stay unchanged. Its formerly pending GC-worker decision is superseded by
the accepted worker disposition/receipt; this brief changes none of that policy.

Reviewed B1a e813d3d445cb47d00ca90757ce4991374b056216 owns Writer and
ComputeRootIdentity. Reviewed RT1 3d3a0027459489e7efc2d3b99c0e46de888054a7
adds Remove. B1b822b48378b43eebc1e2a7ff5ecad9996eb8387cc, generic
JSON88d4e2903c4b1f464444ecbcc1a13c88e131cc73 and
R2d2b276da171382d515d1032332986c44321d4c2c stay frozen.

707c56352d6ca5207d91bc4e200f5987a5b2a7e9 is observed immutable core context,
not an accepted reader handoff. Its process.go matches the inspected committed
de409bee version. Implementation must consume the eventual actual reviewed
core handoff; do not copy707 over subsequent owner changes. No active member
WIP was read.

| Immutable owner | Bytes | SHA256 |
| --- | ---: | --- |
| e813 lib/confctl/gcroot.rb | 553 | 111b24cfb1f1758c0885930681b3ff0beafa7ebeda9445017dd2a35017d983a1 |
| e813 internal/generation/roots.go | 1461 | fb127b45f13b7e4adc20b7db63afa4a85517d1d4bfe6db509fc19b6d6dcd425d |
| e813 internal/generation/write.go | 7944 | f12f0b45dbef8eb5853cedc2638cf9147a05cb18b1b3c3cd3e1b5c01ed03bbac |
| 707 internal/core/process.go | 3159 | 3b9f3b2d355a5e2d9686fa1b1cc33ec7374ce267282cce4f66630153a73edc0c |
| 707 internal/core/engine.go | 6504 | 244026dd601f6f26b80a7617a63300644bea0ca0b59f4529f91139ed11b9cf7b |
| 707 internal/core/log.go | 8082 | 9637a5651a8c9b12818d6ca76270ef7367fb69fa1aa3750cdf067912725c9692 |
| 707 internal/core/cancellation_linux.go | 2543 | c13da67bbeb71233b4789cab7cacdcf7ebf3e0f9e7a052ed767076fc02c4be30 |
| 707 experiments/confctl-go/package.nix | 993 | 9640d740c9809357fd3138d55fe22291e0cbdfa9027c3167cbf30d935b5181dc |
| 707 experiments/confctl-go/fixture-package.nix | 541 | 8f7a167acdbb95d55ceff13af9da39b39ab183af8f120930fcbf09a791f2eb8b |
| 707 nix/package.nix | 710 | 2dcf120e1c8784075dbe06c001b4447db9af5041402d8bee6143288e33172714 |
| 707 flake.nix | 6170 | 2bf07e2c358155ec5d709a8e17ea79dedfe61f2cc1be1dafd1253361cbe40ccd |
| 707 flake.lock | 4178 | 17af06ae76afeba640d695a8e974d76be742e795977d026771c178c523a4eaba |

The original owner directly says:

~~~ruby
def self.dir
  File.join(
    '/nix/var/nix/gcroots/per-user',
    Etc.getlogin,
    "confctl-#{ConfDir.short_hash}"
  )
end
~~~

GCRoot.add calls dir before mkdir_p and again before the symlink destination.
GCRoot.remove calls it once before unlink_if_exists. These literals establish
the Confctl access order and absence of a fallback in GCRoot itself. They do
not establish that Ruby Etc is a bare libc getlogin call. Nil passed to the
path owner is an error, but whether Etc produces nil is a separate question.

### Exact provider recipe, separate from function semantics

Parent's independently performed offline pointer query is recorded in
[evidence/go-b1-login-cached-provider-pointer-v1.json](evidence/go-b1-login-cached-provider-pointer-v1.json):
1852B, SHA256
eba7266147f7864ece9ff0500b3ab8092eb1223fffb395eb26bc63aa65790175.
It binds native0/0.24049260467290878s, literal argv/stdout/stderr and
--offline/--no-write-lock-file; this architect did not rerun that query.

The ordinary recipe root is
/nix/store/67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source.
The immutable root lock follows root.inputs.nixpkgs=[vpsadminos,nixpkgs],
then nodes.vpsadminos.inputs.nixpkgs=nixpkgs_2:
revision8b8c811c7c2541c30382c5de7ed26be055569c60,
NAR hash sha256-CiOTEjmwAmG2AWnaIno9YaCJJmpca2FXPhMAsnrolCg=.
The unrelated e4bae/Kell node is not this provider.

Under that root, all following recipe/patch files were statically read and
remain regular0444. all-packages routes coreutils at line1988 and the Ruby
version set at4937–4949. Relevant recipes and patches were read in full.

| Relative recipe path | Bytes | SHA256 |
| --- | ---: | --- |
| pkgs/top-level/all-packages.nix | 353199 | 9be45b1c4c0e3b6e8d2b90195ec2a73248e90a779e3736b00278a99d95f79f6f |
| pkgs/tools/misc/coreutils/default.nix | 11747 | e758916f25b2ae88f9e923c23abef4154594225d485d222c0486e899194e36ef |
| pkgs/tools/misc/coreutils/CVE-2026-56391.patch | 1455 | 9c0aff4066f4f61c5f7e230d39d57b652a6c70d847a4c306eaa400c29570c338 |
| pkgs/tools/misc/coreutils/CVE-2026-56392.patch | 2059 | d182fa50899f7ba571b090c6d442808395d6981839967c170db85b96609c0f16 |
| pkgs/development/interpreters/ruby/default.nix | 14804 | 3c94e3cf926819ec60b7779fb6e5320da09899e8b07510b655b917720ec5b355 |
| pkgs/development/interpreters/ruby/ruby-version.nix | 2058 | cd688a9e3bcaeee267b6097d5346542948c93da8c901c1a4a70d84d3939e2dde |
| pkgs/development/interpreters/ruby/dont-refer-to-build-dir.patch | 527 | 171dcfb25e35bca0ee1f659f9422136f8b0a4e0ff9e18df68d0910cf691bdca6 |
| pkgs/development/interpreters/ruby/do-not-update-gems-baseruby-3.2.patch | 425 | c91cf7962ea7d0ed0d5f88b2c315d5256f8b25ab428a3c7f2bb328501aeb075a |

Ruby recipe facts: ruby_3_4 is3.4.9; the version constructor makes the source
https://cache.ruby-lang.org/pub/ruby/3.4/ruby-3.4.9.tar.gz,
hash sha256-e7TU9egHzCclHRTZ1ghtGCxbJYdRkeRKsVtwnNen3Zw=
(hex7bb4d4f5e807cc27251d14d9d6086d182c5b25875191e44ab15b709cd7a7dd9c).
The unconditional patch changes tool/fake.rb; the conditional useBaseRuby
patch changes common.mk prepare-gems. useBaseRuby defaults to cross-platform
build inequality. The recipe replaces rubygems library files when enabled,
edits configure.ac/config.guess/config.sub, uses autoreconf and configures
shared/pthread and the declared feature choices. It supplies no explicit Etc
getlogin result or HAVE_GETLOGIN value. Immutable Confctl dependency files
contain no separate etc gem entry; this does not prove the effective loaded
default gem or compiled branch. Those owners still need the selected source.

Coreutils recipe facts:9.11, source
mirror://gnu/coreutils/coreutils-9.11.tar.xz,
hash sha256-OUAk7aCllVIXztqc0SAeZdyPo6opwpURNaSVIdV8PMM=.
Default minimal=true, singleBinary="symlinks", withPrefix=false. The two
patches change uniq/unexpand source/tests; neither is a getlogin patch.
The listed postPatch transformations affect tests, including disabling a
getlogin test only on musl; disabling that test does not establish function
semantics. Configure includes the declared single-binary option and no
explicit getlogin cache result. Actual generated gnulib/configuration and
libc selection are not proved by these recipe defaults. Do not substitute
coreutils-full, uutils, another version or a guessed glibc branch.

A finite ordinary /nix/store filename lookup for exactly the two recipe
release basenames found neither tarball. No source tree was guessed, no
archive member was read, and no absent source was realized or fetched under
the cached continuation. The recipes establish source identities, not the
actual Etc/default-gem, logname or gnulib bodies.

### Frozen acquisition failure and remaining semantic question

Before the separate cached pointer became available, lead selected a bounded
official source-only request. Its first request, to

~~~text
https://raw.githubusercontent.com/NixOS/nixpkgs/8b8c811c7c2541c30382c5de7ed26be055569c60/pkgs/top-level/all-packages.nix
~~~

failed before any HTTP response with URLError/[Errno -3] Temporary failure in
name resolution, native1. No downloaded body/hash or HTTP status exists.
The actual request metadata, timestamps and full traceback remain unchanged at
/tmp/2026-10-09-evaluate-confctl-rewrite-language-b1-login-provider-source-v1/001-acquisition.json,
regular0644/4628B, SHA256
16dbd11b2e7eafe4694da904761ae6a7aa3d22d99e1d503e5bf49873844b9a0d.
No retry, alternate client/mirror or repaired network was used. Reading the
separately established cached recipes did not turn that failure into success.

The exact missing packet is now smaller: those two fixed-source releases, or
independently byte-bound ordinary copies of their relevant Etc/default-gem
and logname/gnulib files, plus directly affecting configuration and patches.
Follow only function/configuration dependencies required by the actual source.
If it requires a libc counterpart, identify it from the selected package
recipe before reading it. Do not nominate an arbitrary branch. This is not
renewed acquisition authority, a request for a broad inventory, or permission
to read held I3/util-linux roots.

There is no source-established semantic counterexample yet. The concrete
hypothesis is: selected Ruby Etc might return USER when underlying login lookup
fails, while declared logname might fail. In that case a no-login invocation
with USER set could proceed in Ruby but fail at the reached Go root demand.
Return the actual function literals and that counterexample to lead before
implementing the semantic policy. Do not add USER/LOGNAME/os-user/UID fallback
or announce this hypothesis as a source finding.

If confirmed, recommend retaining the nominated no-fallback provider only as
an explicitly accepted compatibility narrowing, with its late partial effects
and operator recovery documented. That narrowing has not been accepted here.
Do not silently choose a different user's roots to obtain successful tests.

Keep four layers distinct: Confctl's direct Etc call and path argument;
Ruby's actual wrapper/default gem (fallback, nil/empty, encoding, compile-time
branch); coreutils/gnulib (framing/status/replacement); selected libc and
session/accounting resources. A TTY alone is not a login record and non-TTY
fd0 alone does not establish which lower-layer branch succeeds. No equality
claim should collapse those layers.

## Startable source boundary

| Unit | Files | Owner/dependency |
| --- | --- | --- |
| Core B1-L | NEW internal/core/build_login.go and build_login_test.go; one narrow borrowed-stdin adaptation/tests in the existing captured runner | imp3 after reader handoff/lead assignment, within its B1-P ownership |
| Package B1-L | Minimal linker binding in experiments/confctl-go/package.nix; explicit private fixture composition when needed | Separately assigned package owner; consume the committed core symbol and actual current package handoff |
| Later production roots | Existing B1 core Writer closure and later retention adapter | Exclusive core owner; no public registry/CLI switch in B1-L |
| Product prose | Experimental README and owning generation/build behavior/recovery guide | Implementation owner, lead's final writing pass |

No generation API, persistence model, SDK, CLI option or login framework is
needed. B1-L core can be committed/reviewed with scripted results while actual
provider semantics remain pending; that does not certify production login.
Preserve B1-P's runner, waiter, raw-stream logging and cancellation ownership.
C remains before public B1-U; no core reassignment is implied.

### Existing runner, borrowed original fd0

Keep Process(ctx,root,argv,input []byte) and ordinary callers unchanged.
The observed implementation creates/owns an open pipe for nil input and
bytes.NewReader for nonnil input. Both pipe ends remain open until return;
nil does not mean EOF. Explicit []byte{} does mean EOF.

Extract or extend only its common captured body to accept an already prepared
io.Reader, sharing B1-P's private stream tag/sink:

~~~go
func processCaptured(ctx context.Context, root string, argv []string,
    stdin io.Reader, chunk func(processStream, []byte)) (Result, error)
~~~

If B1-P has landed this equivalent seam, use that same function. Do not add
another runner or stream protocol. processWithTestConnectionLog continues
to prepare/close its own pipe or byte reader and adapts its existing untagged
callback. B1-P owns per-actual-Nix-attempt buffers/progress parsers and flushes;
login never feeds or finishes a build progress parser.

The login adapter passes the borrowed original *os.File directly as the
prepared reader. Preserve its dynamic *os.File type so os/exec uses the file,
not a copying goroutine or new pipe. Capture that original handle at the
eventual invocation boundary; do not look up a later replacement os.Stdin.
It may be a terminal, pipe or regular file. A test handle need not have parent
FD number0; it must become child fd0. Nil means explicit unavailable input;
no /dev/null, /dev/tty, pipe or global fallback. Closed/unusable input fails
through the owned child startup. Never read, seek, close or rewrap the borrowed
file. It remains owned by its caller.

Retain literal exec.CommandContext argv, fixed cmd.Dir=e.Root, inherited
os.Environ(), separate stdout/stderr, and exactly one prepareChild/Start/bind/
Wait/finish sequence. ShellJoin is display only. No shell, new env-clearing
policy, process group, terminal handoff, PID discovery or second waiter.
Inherited Git and interactive SSH retain their separate paths; merged SSH
capture and test-connection behavior remain untouched. Preserve current
cancellation, not a new timeout or retry.

### Private login method, decoding and failure order

The accepted free function was a sufficient private sketch. An Engine method
is the concrete production form so it uses existing processLogStart/Finish:

~~~go
var buildLognamePath string // fixed package linker value; empty when unbound

func (e *Engine) productionBuildLogin(stdin *os.File) (string, error)
func loginFromResult(r Result, runErr error) (string, error)
~~~

The method uses e.Context/e.Root and the shared captured body with borrowed
stdin. Log once around it as Engine.Process does, preserving raw Result
streams for logging and diagnosis. An internal function parameter may script
the call in tests; no mutable global runner hooks or provider registry.
Production path selection never comes from options or environment.

At each reached demand:

1. Require nonempty absolute buildLognamePath, then nonnil original stdin.
   Fail contextually before a child if unavailable. Do not stat/preflight an
   executable or search PATH; actual Start determines missing/permission errors.
2. Execute exactly [buildLognamePath], without arguments/shell, in fixed e.Root
   and inherited environment with original fd0 and separate captured streams.
3. Honor runErr first. Preserve context/start/non-exit wait errors distinct from
   completed status. The observed Result.waitErr permits recognition of a
   non-exit Wait failure even with ProcessState. An ordinary *exec.ExitError
   represents completed status, not an infrastructure category. B1-P owns the
   common treatment; do not silently alter all existing Process callers.
4. Nonzero or signalled child supplies no login. Retain real status/signal and
   streams in the existing contextual error/log style; no retry or fallback.
   Diagnostics are not claimed byte-identical to a Ruby exception.
5. Success requires nonempty stdout ending in LF0x0a. Remove exactly that
   final byte. Return every earlier byte, including CR/space/interior newline/
   invalid UTF8. No TrimSpace, newline splitting, sanitizing or normalization.
   Nonempty stderr on success is captured/logged, not an invented failure.

| Successful raw stdout | Supplied value |
| --- | --- |
| "alice\n" | "alice" |
| " alice \n" | " alice " |
| "alice\r\n" | "alice\r" |
| "a\nb\n" | "a\nb" |
| "alice\n\n" | "alice\n" |
| "\n" | explicit empty string, distinct from nil/unavailable |
| empty or "alice" | framing error; no identity |
| non-UTF8 bytes plus LF | unchanged preceding bytes |

These test the nominated decoder, not alleged output of an unobserved
provider. Do not add early path-character/NUL filtering; the existing path
owner controls reached path errors. Do not manufacture empty identity on any
error. USER/LOGNAME presence in inherited environment does not authorize the
adapter to consult them. No os/user, UID/getent, Ruby, native shim, CGO or
alternate executable fallback is selected.

## Fixed declared package binding

The immutable flake imports its root-followed nixpkgs with the selected system,
then passes that pkgs to experiments/confctl-go/package.nix. Bind the passed
pkgs.coreutils directly, preserving other flags:

~~~nix
ldflags = [
  "-X github.com/vpsfreecz/confctl/internal/core.buildLognamePath=${pkgs.coreutils}/bin/logname"
];
~~~

The reference is evaluated from the stated package set, not an invented store
path, ambient PATH or a machine-specific package set. Package validation must
check the actual embedded absolute reference and retained coreutils closure.
A PATH wrapper is insufficient. Before the private method has a reachable
production consumer, Go may eliminate its linker symbol; do not add a public
probe/command or force an unrelated startup lookup to defeat dead-code
elimination. At that stage claim recipe wiring only. Check the actual retained
binding/closure again with the owning B1 adapter before enabling public roots.
No new compiler/pin/vendorHash/CGO choice;
the module floor is Go1.23. Do not switch the normal Ruby nix/package.nix or
the default development environment in this prerequisite.

The inspected fixture-package substitutes git/openssh/nix/glibc.bin only.
Before root-related package fixtures, supply a private fixture coreutils with
bin/logname through a separate explicitly selected fixture composition.
Do not modify accepted historical recipe/Expected/captures to achieve that.
No runtime provider override is exposed. Root-writing tests also inject a
private roots directory: fake Nix or fake logname alone cannot protect
/nix/var/nix/gcroots/per-user.

The package owner waits for explicit handoff and preserves the accepted narrow
getent wrapper correction and all actual landed package edits. No concurrent
edit of another owner's recipe. A later selected normal Go package reuses the
same binding, not another login implementation. Unbound source builds retain
non-root commands and fail only on reached production root demands.

## Lazy root calls and persistence

Capture the invocation's physical e.Root; use it consistently for the existing
Writer and ComputeRootIdentity. At each roots() call, invoke
productionBuildLogin(originalStdin), then ComputeRootIdentity(fixedRoot,&login),
then return Directory. On error supply no directory. Do not cache the login
or resolved root path, call it at startup/Writer construction, or prevalidate
a set of pending writes. Existing root namespace/path resolution remains
generation-owned, with stable-checkout assumptions and no concurrent rename/
mount transaction.

| Reached operation | Calls and effect order |
| --- | --- |
| Read/list/selection; no work; reused record with SetCurrent | zero login/root calls |
| New Save | generation mkdir → top/rollback/ordered input links → JSON open/write/close → roots → caller SetCurrent |
| Each added root | login/identity → mkdir → login/identity again → symlink |
| K input roles, successful Save | 2*(2+K) calls, top then rollback then ordered inputs |
| Each removed root | one login/identity before unlink, including an absent root whose ENOENT is ignored |
| K input roles, successful Remove | 2+K calls, before local links/files/directory deletion |
| Second add-demand failure | retain mkdir, record and earlier roots; no reached symlink |
| Later removal/login error | retain completed unlinks, stop before later root/local-file effects; no current repair |

A JSON close failure happens before any root demand. Save success precedes
SetCurrent; reuse does not need login. The accepted nonstring rollback
admission exception, same-second collisions, record formatting and exact
source partial effects stay intact. Login must not resample B1b's one
generation clock; process-log clocks are separate.

Matching login bytes keep the existing physical-checkout hash/root namespace
compatible with old/new records. Moving a checkout changes its namespace as
already specified, with no relocation/repair. A provider mismatch can alter
success or namespace and needs a lead compatibility disposition. Extra child
creation/log entries and provider-specific start/framing/cancellation errors
are explicit port differences, not Ruby runtime equality.

Late failures can leave complete records with incomplete roots and no current
update. Removing content is sequential and irreversible. Returning to Ruby
does not recreate removed links/records or repair incomplete new roots.
Document inspection of the actual retained prefix before retry; do not offer
automatic rerun, rollback, root migration or repair.

## Finite verification plan, not executed

Quick source checks are assigned only after lead disposition. Use the actual
handed-off core plus reviewed generation packages in the declared environment.
Commit and affected independent review precede longer package/provider/native
checks; long/uncertain work belongs to a fresh policy watcher.

Add meaningful tests in build_login_test.go and the narrow affected Process
tests, preserving old oracles:

- Pure decoder table above; status0 with stderr; nonzero with plausible stdout;
  signal; run/wait error before status/framing; no identity after failure.
- Scripted literal one-element argv, fixed root/context/environment policy,
  exact borrowed file pointer and one run. Unbound/relative provider and nil
  stdin make zero child calls. Avoid process-wide global test mutations.
- Later disposable fake-child runner checks: fd0 file identity reaches child,
  parent handle stays open/unconsumed/unrewound; ordinary nil open-pipe and
  explicit empty EOF behavior stay different. Missing/permission/closed-input
  failures retain categories. No real logname is used for these checks.
- Separate stream capture and exactly once start/finish logging; no build
  progress feed/flush, no duplicate Wait. Preserve test-connection, merged SSH
  and inherited Git/SSH tests; scripted cancellation errors do not establish
  real terminal/process acceptance.
- Compose actual Writer/Remove with scripted login and explicit private roots.
  Zero/one/two input roles give successful add-demand counts4/6/8 and removal
  counts2/3/4. Failure on demand2 and a later demand exposes caching/order bugs.
  Compare complete before/after private tree bytes, modes and links, including
  earlier effect residue/current. Root-mapping stays private independently of
  the supplied username.
- Reuse, empty selection, early constructor/Save and JSON-close failures make
  no unnecessary login calls. Missing roots still demand login before ignored
  ENOENT; late Remove failure retains earlier root unlinks.
- Pure ComputeRootIdentity checks need no root writes: physical path/alias
  agreement, moved-checkout difference, nil refusal and empty-value distinction.

Run focused Go checks for the affected core/generation consumers, go vet and
formatting at the assigned head; broaden only for actual affected callers.
No check is claimed passed here. Real Nix, GC, I2, handle79393, account changes
or enormous workloads are not quick checks for this seam.

### Original versus provider, after exact source admission

Bind the selected original Ruby executable, actual Etc/default-gem load path,
declared coreutils logname, libc and relevant configuration before comparison.
No ambient executable substitution. Observe login alone, never GCRoot.add/
remove or Save. A minimal nominated original payload distinguishes nil,
empty and arbitrary bytes:

~~~ruby
require 'etc'
v = Etc.getlogin
if v.nil?
  STDOUT.write("nil\n")
else
  STDOUT.write("string\n")
  STDOUT.write(v.bytesize.to_s)
  STDOUT.write("\n")
  STDOUT.write(v)
end
~~~

Use literal argv [absoluteRuby,"-e",literalPayload] and
[absoluteDeclaredLogname]. Preserve complete raw separate streams, native
status, signal and start/wait errors; compare the Ruby tagged value with the
specified final-LF decoded logname value without normalizers. Record exact
CWD, nonsecret environment, fd0 identity/type/input and session/accounting
fixture. Neither child writes production generation/root data.

| Cell | Private fixture | Question |
| --- | --- | --- |
| L1 | Source-supported login accounting and matching controlling terminal/fd0 | ordinary identified-login case |
| L2 | same accounting/session, fd0 pipe | fd0 versus session/accounting dependence |
| L3 | same accounting/session, fd0 regular file | literal inherited-file behavior |
| L4 | PTY with no login-accounting entry | TTY alone does not certify login |
| L5 | no-login/no-controlling-terminal, USER and LOGNAME absent | nil/unavailable/status behavior |
| L6 | same L5, USER=fixture-user and LOGNAME=other-user | actual fallback/precedence |
| L7a/L7b | same L5, USER empty; then USER absent/LOGNAME only | empty presence versus absence |

These are exact finite case nominations, not predetermined output claims.
Set all remaining environment entries explicitly from the selected original
package's loader requirements; retain them in the future invocation record.
Source admission must identify the concrete private accounting/session
resources. Use a separately selected already-declared disposable test guest
if real login accounting requires it. Do not edit workstation utmp/wtmp,
loginuid, NSS/passwd/PAM, terminal ownership or production roots. The flake's
declared x86_64 test-runner is available as a design route, not selected for
execution here. If a safe fixture is missing, report those cells pending;
a fresh PTY is not a substitute for a successful login fixture.

Stop the selected comparison at first unexpected infrastructure/provider/
framing result or semantic counterexample, preserving all raw data. Do not
retry, repair accounting, change identity variables or use another provider
to obtain equality. Bring the exact mismatch to lead. One no-login observation
does not establish all terminal/session combinations.

After committed affected review, separately check the packaged absolute
binding/coreutils closure and original source admission. A fake-provider
package test proves wiring, not logname/Etc equality. No new Ruby dependency
may enter the normal Go closure. x86_64 results do not certify aarch64 merely
because both systems are declared.

Public root integration still requires accepted reader handoff,
reviewed B1-P/B1-A, C-before-B1-U, resolved provider-source disposition and the
selected finite comparisons. Mixed records, actual Nix/package and native
TTY gates remain separate. No full29 readiness, default switch, deployment
or merge follows from this private prerequisite.

## Handoff, prose and release

Once implemented, update experiments/confctl-go/README.md's actual package
prerequisite/capability prose. On eventual public mutation, put login policy,
late-error residue, stable-checkout namespace and irreversible recovery limits
in the owning generation/build guide; keep temporary observations/revisions
in session records. Lead retains the main user-facing writing pass. No project
prose or existing design is edited by this task.

Next assignable unit: imp3's borrowed-input captured seam, private login decoder/
method and scripted/disposable checks at its actual accepted handoff, within
B1-P ownership. The package linker prerequisite follows under a separately
assigned owner. Neither unit enables public root use. No generation API gap
or new runner is required.

Remaining material prerequisite: exact Etc/default-gem/logname/gnulib source
and effective configuration from the identified releases, absent in the
authorized ordinary release paths. Lead must settle any actual fallback/
provider mismatch before semantic implementation/public roots. No fallback
or compatibility narrowing is silently selected. Independent Go families
and private build integration continue.

Identity was reconfirmed with native0 dev-session current in tracking CWD,
both DEV_SESSION environment variables absent, and live roster67: root
01a12199-96b2-7773-8d2a-4f54a78c7f6e; architect0
01a12199-9e12-7fb2-9ffa-9bfff18c2b53, ready Astra/xhigh/design/workspace_write,
saved instructions unchanged. Required workspace guidance/documentation/
handoff skills and immutable repository AGENTS were read or reused after
full-byte unchanged confirmation.

Release boundary: exactly this new tracking file. Require complete absence
including dangling link, O_EXCL/O_NOFOLLOW, regular0644 and full literal
readback/bytes/SHA. Guard49 finite named prior designs/guidance/receipts/recipe
controls, including the eight held docs and frozen acquisition failure.
Parent-mutable state/plan/portal and owner WIP are excluded. Exact insertion
nomination adds all released bytes to the previously absent path. Exact
inverse nomination removes only that matching new artifact after checking
full bytes/type/mode/identity, restoring absence; it is not executed or
authorized cleanup. The released hash and actual guard result are reported
separately, not embedded self-referentially.

No source/tests/application/Expected/fixtures/captures/current designs changed.
The only additional task write is the separately authorized source-only
failure receipt in its new disposable namespace. No provider, Ruby, Nix,
compiler, package, test, login, TTY, production-root, review, portal,
artifact-registration, tracking-commit or lifecycle operation ran here.
handle79393 is excluded. Session remains open.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
