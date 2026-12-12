# Independent operational review

No unresolved findings. No Blocking or Important findings were identified.
An advisory stale summary was corrected: state.md now records that the original
blame was successfully resumed and later exited, with subsequent caller activity
bounded and separate from the repacks.

Reviewed independently as standalone reviewer `/root/operational_review`, using
the assigned installed-catalog policy `gpt-6.1-sol/xhigh`; no eligible retained
reviewer was available. Risk: high because terminating maintenance processes can
affect repository data. Lanes: general, scope/proportionality, and risk/compatibility.
This review covers runtime configuration and incident recovery, with no software
branch readiness claim.

## Assessment

The mitigation is proportionate. It uses Git's settings, stops only the recorded
redundant maintenance trees, and leaves portal implementation and Git patching as
separate follow-up work. The snapshot contains 289 unique stopped PID/start
identities: 97 maintenance, 96 repack, and 96 pack-objects. The recorded identity
checks, children-first SIGTERM/SIGCONT, and absence of pack/ref deletion are a
reasonable recovery method. Historical CWD checks and signal delivery are recorded
evidence rather than independently replayable observations.

Read-only inspection confirmed effective Linux settings `maintenance.auto=false`,
`gc.auto=0`, `gc.autoPackLimit=0`, and user `maintenance.autoDetach=false`.
The source supports the reported lock failure: maintenance acquires its lock
before daemonizing; the original parent's exit removes its owned tempfile.
Foreground maintenance skips that fork, retains the lock until rollback, and its
GC subprocess explicitly receives `--no-detach`. The recorded foreground fixture
does not overclaim proof of concurrent exclusion.

The XDG key is currently effective. The higher-priority managed `~/.gitconfig`
has no competing key and remains an immutable-store symlink. In this environment,
`git config --global --get-all maintenance.autoDetach` does not read the XDG key;
ordinary effective-config lookup does. The final rollback wording explicitly
targets the XDG file and the three local keys while preserving unrelated settings;
verify the resulting effective values when rollback is eventually authorized.
The documented prerequisite—fix the defect or provide equivalent protection
before rollback—is appropriate.

At review time no maintenance/repack/pack-objects/blame process was visible and
about 69 GiB memory was available. This corroborates containment. It does not prove
complete object integrity; the bounded readability checks are described accurately.

The inspected installed portal source already disables lazy fetching, applies a
four-second deadline, and combines raw metadata with numstat and unlimited rename
candidates. The recorded earlier timeouts and bounded comparison probes support
an independent comparison-cost problem. The proposed metadata-first/on-demand
approach is sensible follow-up, retaining explicit no-renames metadata enumeration,
bounded rename work, unavailable-content results, and the real comparison base.
It is a proposal, not a reviewed or deployed implementation.

## Residual risks and required conclusions

- Foreground automatic maintenance can delay other ordinary Git commands.
  Explicit detach flags, configuration overrides or isolated environments bypass
  the user setting; scheduled/manual operations require separate care.
- Linux housekeeping is disabled until explicitly scheduled with serialization
  and resource bounds. The upstream defect remains unfixed, and managed Home
  Manager configuration has not yet absorbed the user workaround.
- No full fsck was performed. Existing concurrency may have affected unreachable
  objects before recovery; this review does not certify exhaustive data integrity.
- **History:** inspected coordination commit `067b86d239b4726c785f88686e857057a074c1b4`.
  No implementation branches or obsolete implementation history are in scope.
- **Migrations:** no migrations or changed persisted-state format.
- **Repeated updates:** no dependency/pin/generated-artifact update streams;
  consolidation is not applicable.
- **Documentation:** plan/state and this packet correctly house individual
  incident execution, evidence, rollback constraints and proposed follow-up.
  No reusable application contract or supported upgrade path was moved or removed.
  Disposable raw evidence is summarized in retained Markdown. Placement and
  factual preservation are appropriate after the summary and rollback corrections.

No network access, Git/config/process mutation, heavy tests or nested agents were
used for this review.
