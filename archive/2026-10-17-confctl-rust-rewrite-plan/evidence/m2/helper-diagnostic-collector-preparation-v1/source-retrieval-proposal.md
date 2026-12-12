# Exact missing source request

Proposed follow-up only. No upstream retrieval or Nix action is performed by
this packet. This request obtains source text/provenance, not tools or binaries,
and authorizes no compilation, source import, configure script or other code.

The authoritative request list is source-retrieval-inputs.json together with
tool-pins.json. Each source is linked to the exact installed output by its
retained derivation. Keep the derivation files immutable and retain every
response/redirect URL, native retrieval status and checksum result separately.

| Required source | URL from retained derivation | Expected integrity |
| --- | --- | --- |
| bubblewrap0.12.0 | https://github.com/containers/bubblewrap/archive/v0.12.0.tar.gz | Recursive unpacked source/NAR SHA256 `567849e5b7a3dff1931dc53cf8093247b7f727428a0eea1cf78485c68e20ae19` |
| strace7.2 | https://strace.io/files/7.2/strace-7.2.tar.xz | Archive SHA256 `4bde6246926890dcee824f6e6ac42a06752f47d77e5097d86e3c0d6d4b709fe5` |
| Python3.13.15 | https://www.python.org/ftp/python/3.13.15/Python-3.13.15.tar.xz | Archive SHA256 `1e66a7945a48390ee4c2a4268a0e4185884059a13c4aab6d148aa208deea4a76` |
| bash5.3 | https://ftpmirror.gnu.org/bash/bash-5.3.tar.gz | Archive SHA256 `0d5cd86965f869a26cf64f4b71be7b96f90a3ba8b3d74e27e8e9d9d5550f31ba` |
| bash patches001-009 | Nine exact URLs and flat hashes in source-retrieval-inputs.json | Verify each patch independently, in declared order |

The bubblewrap version tag URL alone is not an immutable source identity. Its
fixed recursive tree hash must match before reading it as the installed source.
A source provider can instead supply the already verified exact tree and
integrity receipt. If fetching the archive is separately released, retain its
raw bytes/hash too, and use a separately approved correct recursive verifier.
Do not silently substitute a flat archive hash, guessed commit, nearby version
or newly resolved source. No Nix hash/fetch/materialization command is released
by this proposal. If such a read-only verifier is selected, name its exact
command and authority in the follow-up release rather than run it now.

Unpack only as inert data under a new owned evidence boundary, never into the
live repository or a system/store path. Preserve source permissions/link text
for integrity without executing or following archive links. Retain the existing
Python local patches and shell pgrp-pipe patch, plus derivation postPatch/build
settings. Their provenance and transformations belong in the source readback;
upstream text alone does not establish the final installed behavior.

The first required readback covers:

1. bubblewrap main/setup/namespace/PID1/status-fd/native wait and abnormal-exit
   source: rootless/non-setuid prerequisites, proc accesses, reaping until empty,
   signal/death-cascade behavior, launcher status and lost-child handling.
2. strace exec/argv printing, hex byte encoding, unabridged arrays, unfinished/
   resumed matching, fork/clone/thread/exec lineage, wait/exit/signal handling,
   proc metadata accesses, tracer abnormal-exit/detach behavior and exact flags.
3. CPython POSIX spawning, pidfd/waitid/waitpid wrappers, signal interruption,
   ECHILD, Popen poll/wait/finalization, threading and server ownership. Installed
   Python source is partial evidence; C implementations remain missing.
4. Patched shell script startup and exit builtin: empty streams/no child for
   the three fixed exit-only stubs, with all startup injection excluded.

Only then can the collector source, finite parser, input writer, receipt schema
and exact command/closure be authored against demonstrated contracts. A need
for real procfs, host privilege, unsupported custody or an additional supervisor
returns to architect/lead as a finding; no workaround is implicit in retrieval.
