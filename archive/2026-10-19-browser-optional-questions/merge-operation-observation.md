# Foreground integration observation

Run3244c259-a5d3-4537-a149-e373c3acd23d prepared and admitted all four merges.
Its foreground caller exited75 with "integration driver is already running".
One observer status request also returned that error; the exact contender was
not established. Admitted jobs continued and succeeded independently.
A single ordinary integration-resume --no-wait on the same run finalized its
records and tracking publication. No new merge request or repeated push was
created. Evidence: merge-integration.stderr, merge-monitor-report.md and
merge-resume-result.json. Never treat this caller exit as a failed Git merge.
