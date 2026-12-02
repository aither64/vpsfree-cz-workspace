# D17 CVE-2026-99298 extack-lifetime adaptation evidence

## Scope and authority

D17 adapts the already approved CVE-2026-99298 correction for safe livepatch
module removal. It adds no corrective source, prerequisite, caller, drain
protocol, ABI change, test trigger or security algorithm. The accepted D16
design snapshot is `design.md` SHA-256
`fb92253b73db5add38f326480dfc34cd5c46d174a376dc866e931b0e17150bf8`.

The exact source identities are:

- target: `1dfea587406b7dd79973831d1677fb2418e5e9aa`;
- approved stable source:
  `0a978359afe76aadfbc57acee88c08999543a7ae`, first released in 6.12.117;
- upstream source: `363c8c79220d0db4d65dcd570529ddda15067cb5`;
- adapted source: `f62db2f88d7bd211a7eb95aae4ad55d89ff0d206`, tree
  `587107d2647b037539043c9bdccac68544e5c395`;
- source branch:
  `refs/heads/2026-11-18-livepatch-backport-process-metrics-lifetime`.

The adapted commit has the exact target as its sole parent and changes only
`net/ipv4/metrics.c`. It was created in the registered isolated worktree
`worktrees/2026-11-18-livepatch-backport-process/linux-metrics-lifetime`.
The branch was absent remotely before publication. A normal non-force SSH push
published only that dated ref, and a fresh `git ls-remote --heads` returned the
exact adapted head. The Linux tree had no push-triggered workflow files, and no
default, native-version or final-backports ref changed.

## Faithful source adaptation

The stable source adds one validation after metric conversion: if the cwnd
metric is both locked and zero, report `Locked cwnd metric must be non zero`
and return `-EINVAL`. The adaptation preserves that predicate, return value,
message and location. Its only source difference from the stable file is:

```c
if (extack)
	NL_SET_ERR_MSG_FMT(extack, "Locked cwnd metric must be non zero");
else
	NL_SET_ERR_MSG(NULL, "Locked cwnd metric must be non zero");
```

The target `include/linux/netlink.h` defines
`NETLINK_MAX_FMTMSG_LEN` as 80 and embeds `_msg_buf[80]` in
`struct netlink_ext_ack`. `NL_SET_ERR_MSG_FMT` formats into that buffer, traces
the buffer and assigns `_msg = _msg_buf`. The diagnostic is 35 bytes plus its
terminator, so it cannot truncate. The macro does nothing for a NULL extack;
the explicit else branch therefore retains the canonical ordinary macro's
trace-only NULL behavior.

The canonical `NL_SET_ERR_MSG` instead creates a static local array and stores
its address in `_msg`. The unpatched ACK path reads `_msg` after
`ip_fib_metrics_init` returns, may sleep while allocating the ACK, and reads it
again. A reverse KLP transition can converge after the patched frame returns
and remove the module while that pointer is still live. The non-NULL adapted
path leaves only the caller-owned `_msg_buf` address in `_msg`. Its format
literal is consumed synchronously while the replacement frame remains tracked.
The NULL path stores no pointer.

## Focused configured object admission

The focused check compiled only `net/ipv4/metrics.o`; it did not build or link a
kernel, vmlinux, module or reference artifact. It reused:

- packaged config SHA-256
  `8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`;
- target vmlinux SHA-256
  `8dbf74298340f1d1ddbc3665140ea599485af2cb7410e956faf8c04a28f4d864`;
- target-full `Module.symvers` SHA-256
  `fb84a27c73e16a5b4ecd1e3d74031186ee70c8c80bdd72261d535e16fb12c9d6`;
- retained built-in CDO subset SHA-256
  `7c335d4b2aeeea6bf16c8d064aae9c2567e4e789d1b5a95720152ac6cc8925ad`;
- retained parent symtab SHA-256
  `91a09174534218765d6038a9508f5df49ccd49c7a5175435a69f05c2e48d5b74`;
- GCC 15.3 saved command/environment, generated dependencies, stackleak
  plugin and objtool from the retained producer;
- pinned create-diff-object SHA-256
  `cb62990e91eabdf1fe277d5d037c2896595e8a3bd638881d367b5dc98cd3742d`;
- the empty Linux 6.12 create-diff-object flag set.

The retained dependency file contains 843 unique paths. Every path was present
and byte-equal to its exact archive input or copied retained generated input,
apart from the intentionally replaced `net/ipv4/metrics.c` source. The complete
release-2 replay's changed `include/net/gso.h` header is absent from this
translation unit's dependency set. Compilation and objtool completed in 22
seconds with empty logs. The
candidate source SHA-256 is
`ba3d7703b9cf2a93b13b135e1cd222283a2e09d3aca0debe130c22d555be9e86`,
and the patched object SHA-256 is
`e66f5a032f8af4ecf33db53dd1f3d5e85558c31b43629fd67a84fc2604cbfb2a`.

The first diagnostic CDO invocation used the retained top-level `metrics.o` as
the original and stopped before output because that file is the canonical
patched object, SHA-256
`824f4233041216c250faa64e6aecba5befef4b7f243fb259f1528c1e7cb9dd0c`,
not the native original. The corrected CDO invocation reused the already
compiled candidate and exact environment; it did not recompile. Its original
is the producer's native `orig/net/ipv4/metrics.o`, SHA-256
`d4eb1f0bc5bbc61c6e639d460fc0abf98c018442daeaf95854bededa6c14fe07`.
CDO exited zero and produced SHA-256
`b4c9f312e373adaebc3376dae56ce381a3151aca8beebe65ae87d4c62c1ca461`.

The result contains exactly `ip_fib_metrics_init` plus its 16-byte entry prefix.
The target vmlinux and native object each contain one function, one prefix and
one patchable-function-entry relocation, so the redirect is
`vmlinux:ip_fib_metrics_init@0`. No helper, clone or additional caller is
emitted.

The adapted object adds only `snprintf` to the canonical undefined-symbol set.
It and all nine unchanged imports occur exactly once in both target-full and
built-in `Module.symvers`. `snprintf` resolves to target vmlinux with CRC
`0x656e4a6e`. Final framework and linked-module import/CRC proof remains a
central producer gate.

## Complete extack destination ownership

The CDO disassembly proves the non-NULL new-message path computes
`extack + 0x37`, which is `_msg_buf`, passes it to `snprintf`, traces that
buffer, then stores the same caller-owned address at `extack->_msg`. The emitted
format section contains exactly `%sLocked cwnd metric must be non zero%s`; the
empty-string section supplies the two synchronous `%s` arguments. The NULL
branch calls `do_trace_netlink_extack` with module-local `.rodata.__msg.0`,
which contains exactly the 35-byte message and terminator. It does not assign
that address to extack.

The four unchanged diagnostics in the inlined `ip_metrics_convert` body are
not copied into output module data. CDO emits KLP relocations to their exact
native vmlinux objects for both trace and extack assignment:

| Source message | Native symbol | Size | Sympos |
| --- | --- | ---: | ---: |
| `Invalid metric type` | `__msg.3` | 20 | 26 |
| `Unknown tcp congestion algorithm` | `__msg.2` | 33 | 29 |
| `Invalid attribute in metrics` | `__msg.1` | 29 | 38 |
| `Unknown flag set in feature mask in metrics attribute` | `__msg.0` | 54 | 37 |

Those targets are native-persistent read-only data. The CDO contains none of
their sections. Consequently, every message address that can remain in extack
after the replacement returns is either the caller-owned buffer for the new
diagnostic or native kernel data for an unchanged diagnostic. All module-owned
message and format data is synchronous-only.

Raw disposable compile, ELF and CDO evidence is retained under the ignored
`.d17-metrics-focus-output/` and `.d17-metrics-focus-cdo-r3/` directories. The
extracted disposable source tree is outside the repository at
`/tmp/d17-metrics-focus-output-source/` so its nested Linux `.gitignore` files
cannot expose it to workspace tracking. None of this is a release artifact.

## Payload and application

`ipv4-reject-locked-zero-route-cwnd.patch` is fresh, byte-equal
`git format-patch -1 --stdout` output for the adapted commit:

- SHA-256:
  `ec36eb6a3c7b615206fc5f60cac377808ecbb2d72f66e54ef39e0a81fe87a259`;
- Git blob: `4da9cb05dc1aff00c1a12c6a51ba6df4fa65a539`;
- stable patch ID: `2c0a9118aaca1b5a5e2232c4a55186201d9554b3`.

An alternate index loaded from the exact target accepted the payload with
`git apply --cached --whitespace=error-all`. The resulting tree is
`587107d2647b037539043c9bdccac68544e5c395`, exactly the adapted source commit
tree, with no whitespace error. The patch keeps payload revision 1 because the
batch has not been published or qualified.

## Application metadata and operator contract

The D17 application boundary is exactly:

- `os/livepatches/batches/6.12.113/2/fixes/ipv4-route-cwnd-zero.nix`;
- `os/livepatches/batches/6.12.113/2/patches/ipv4-reject-locked-zero-route-cwnd.patch`;
- the CVE-2026-99298 source and lifetime-qualification text in
  `docs/os/livepatches/6.12.113.md`.

The descriptor retains the same fix, payload, CVE, oracle and
`vmlinux:ip_fib_metrics_init@0` identity. Only the source repository and commit
change to the published adapted authority; stable and upstream identities stay
unchanged. The existing ordinary route-metrics oracle remains valid because
the validation predicate, error and exact diagnostic bytes are unchanged.

The target page records the adapted source and the focused extack-lifetime
result without claiming a complete module or qualified runtime. It preserves
the preventive coverage limit: activation rejects only new locked-zero IPv4
route cwnd metrics. It does not repair pre-existing FIB or destination metrics,
TCP metrics-cache entries, or initialized sockets. Operators must establish or
clear that state as already documented; otherwise activation alone is not
complete mitigation.

The application edits are based on clean application head
`5ee2184176f6692a9e0e870f8ea8a9e24a51bd4f`, tree
`691678f2e8ba81cf32ea78153cae4fb58b447230`. After the lead's writing and
fidelity pass, the exact three-path commit is
`81b4a749b7f8541693da9980d440740c80df24e2`, tree
`c25a6cc06c975fa2ce558d182989c8dd5c2ef60d`. Its file identities are:

| Path | SHA-256 | Git blob |
| --- | --- | --- |
| `docs/os/livepatches/6.12.113.md` | `89aaacee82eb9df4180334f4802fd10d2c1169215c6e5d0667b50321a8e59fa4` | `e06f6b50f774190ac87fc2b79b85c474921d0b2e` |
| `os/livepatches/batches/6.12.113/2/fixes/ipv4-route-cwnd-zero.nix` | `3641ac52f0bae33aaf6cb42e9778a9297cbd8c262860ca82a383f7810132aabd` | `9dae93668820cf054d93980608aa13eb078258b5` |
| `os/livepatches/batches/6.12.113/2/patches/ipv4-reject-locked-zero-route-cwnd.patch` | `ec36eb6a3c7b615206fc5f60cac377808ecbb2d72f66e54ef39e0a81fe87a259` | `4da9cb05dc1aff00c1a12c6a51ba6df4fa65a539` |

The target page no longer claims the historical combined replay tree for the
adapted payload set. It says the complete 38-payload replay must be refreshed.
The central owner still owns that replay, final module/framework and `.klp`
inspection, capture, whole-stack qualification and runtime evidence.

The three owned paths pass working, cached and committed `diff --check`. The
descriptor passes `nixfmt --check` and `nix-instantiate --parse` in the declared
clean-B4 toolchain. MkDocs 1.6.1 built the complete documentation with
`--strict` in 1.17 seconds; its only messages were the three existing
informational navigation omissions. Git attributes retain the numbered-batch
patch-only whitespace exception and leave the descriptor and target page
unspecified.

The mandatory clean-B4 Overcommit run passed RuboCop and Nixfmt. Commit-time
Nixfmt, SingleLineSubject, TextWidth and TrailingPeriod hooks all passed in the
declared Bundler child environment. Hooks changed no file. The application
worktree and index are empty after the commit. The application branch is ten
commits ahead of its remote ref, which remains at
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`; D17 performed no OS push.

No helper, validator, oracle or ordinary-operation contract changed, so no
operation fixture was rerun. No full producer, aggregate source replay, VM,
deployment or production read was performed.
