# RTNL capture status and verification

Count missing starts, mismatched owners, invalid timestamps and invalid
slots separately at release. Retain unmatched as their sum in the collector
JSON and include unmatched_reasons. Preserve overwritten. No new hooks,
per-task maps, scans, or persistent state. Use the existing BSS snapshot.
The owner at attachment and callers queued before fexit was installed
can release without a recorded start. A missing start alone cannot tell
why acquisition was missed. Never assign time to an unmatched release.

With completed or open holds, allow observed if every unmatched release
has a missing start and there are no overwrites. With no evidence and no
errors, emit empty. Otherwise emit incomplete. Keep failed for collector
and protocol failures. Validate counts and total before accepting reasons.
Legacy reports with unmatched releases remain incomplete. Older oomd
readers ignore the extra field and keep the conservative classification.
No coordinated deployment, migration or rollback requirement.

Verify BPF/Rust package compilation, serialization and tests, oomd specs,
legacy, malformed and empty input, active and completed owners, errors,
formatting and hooks. Review the committed range, then test both RTNL VM
scripts, including pending watcher and pre-existing owner. No added VM
workload. Operator references in docs/os cover interpretation and limits.
