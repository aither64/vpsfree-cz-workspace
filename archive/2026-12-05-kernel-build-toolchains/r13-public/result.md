# R13 actual-tool feasibility result

R13 ended in a reconciled compilation failure at accepted source head
`fb96b56c270f22e7e36ed959cb2a813653e3c8b5`. No application, source, index,
history or selected system changed.

The single native build ran from 16:25:32.672102153 to
17:02:18.225726059 UTC (2205.553623906 seconds). Native client exit was 1;
GCC builder exit was 2. The first fatal compiler diagnostic is at original
`tool-build.stderr` line 13785: GCC libsanitizer
`sanitizer_platform_limits_posix.cpp:483:31`,
`sizeof(struct termio)`, rejects incomplete `__sanitizer::termio`.
The failure propagates through `all-target-libsanitizer` to `make all`.
The copied diagnostic and exact compiler command are retained in
`compiler-failure-copied.txt`; no source diagnosis or repair was performed.

All eight binutils and six GCC patches applied in the real tool derivations
under the unchanged zero-fuzz policy. GCC executed its real preUnpack and
forwarded postPatch/BASE-VER guard, then configured and compiled. The real
preUnpack also reported a missing candidate bintools
`nix-support/libc-ldflags-before` twice before continuing. These observed
nonterminating diagnostics remain an explicit setup limitation.

Binutils, nuke-refs, bintools, the existing-compiler build wrapper and build
stdenv completed. GCC failed during build; its install/fixup and the final
candidate cc/stdenv never ran. Exact local reconciliation records 13 valid
and 10 missing approved root/helper outputs (8 of 18 selected candidate
outputs valid), with none of the 18 candidate links created. The failed tree
`/nix/var/nix/builds/nix-2556819-3212000885/build` is preserved.

Session 74177 and all watcher work terminated; the saved local observation
shows no nixbld processes and the same running daemon. Source/index remain
clean. No timeout, interruption, retry, capture, fixture operation or cleanup
ran. Prepared capture files remain unexecuted evidence.

Authoritative receipts: `inputs.json`, `failure-assessment.json`,
`partial-output-status.json`, `actual-links.json`, `quiescence.json` and the
original `tool-build.*` files. Next dependency is a bounded architect-owned
compatibility decision and explicit new allocation; this result grants no
compiler retry, capture, kernel qualification or production admission.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/)
