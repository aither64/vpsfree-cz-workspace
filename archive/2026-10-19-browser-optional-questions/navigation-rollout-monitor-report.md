# Navigation rollout monitor report

- Result: passed; driver exit status 0.
- Driver: recorded PID/PGID 3128005 (`setsid --wait bash .../navigation-rollout.sh`), started 2026-10-20 17:01 CEST and completed 17:24 CEST; elapsed approximately 23 minutes.
- Stages: system preparation succeeded with snapshot `sha256:d0c2c581c5f11ed248b3f98b5cf8fbc7919ba704f6f72d9114270abecea6b624`; profile preparation succeeded with snapshot `sha256:0df1ff8e08bd4978163d4c733d8464f03b447012b3c53043d4583f142cc71178`.
- Exact jobs: system `33015e1f-b3da-4620-8960-2d39e952b5ea` succeeded; profile `744f0860-6c86-4145-8c6f-7d836b13c36d` succeeded.
- Approvals recorded by the driver: system `eaa6dfbe-0e0f-4458-a26c-5ec5a5ffa9bb`; profile `d0c80b0f-07ed-441d-8a57-f63c42aaeb66`.
- Reservation: `90fb300f-69f5-41e4-a04a-7762125cd713`, listed in the receipt; user instructed it stays held.
- Failure excerpt: none; no failure observed.
- Running operations: none observed at completion; driver PID had exited. No cancellation or retry was taken.
- Artifacts: `navigation-rollout.log`, `navigation-rollout.exit`, `navigation-system-prepare.{json,log,exit}`, `navigation-profile-prepare.{json,log,exit}`, `navigation-deployment-prepare.exit`, `navigation-deployment-jobs.json`, `navigation-post-submit-status.json`, `navigation-deployment-result.json`, and `navigation-rollout-monitor-progress.md` in this directory.
