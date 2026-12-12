# CI results

Measured on fresh GitHub-hosted `ubuntu-latest` jobs on 2026-09-11. Times below
are job start to completion, excluding queue time. No failed run was accepted
through a rerun.

| Repository and exact head | Run | Result | Job time |
| --- | --- | --- | --- |
| codex-web `b01063d805b5604b91bc0ad9b9e32800ad9429cc` | [34605814093](https://github.com/aither64/codex-web/actions/runs/34605814093) | Passed | 42 seconds |
| dev-workspace `ab4f3dd90aaca4330d656111cf848a95f76cf05d` | [34606430188](https://github.com/aither64/dev-workspace/actions/runs/34606430188) | Passed | 2 minutes 5 seconds |
| vpsfree-dev-workspace `467de83922b387cb4ef5b6af26d5fc5aa10ebb68` | [34606531744](https://github.com/vpsfreecz/dev-workspace/actions/runs/34606531744) | Passed | 2 minutes 22 seconds |

Both workspace feature jobs meet the under-20-minute cold CI target. Generic
evaluated all checks in 24 seconds and built the package plus focused checks in
91 seconds. The organization flake check took 132 seconds.
The host VM job was correctly skipped for this feature push; separate local VM
verification is recorded by the integration worker. The provider's flake check
took 32 seconds.

## Cold-build cause and remedy

Published baseline logs show that source compilation of the unchanged Codex
dependency dominated the old jobs:

- Generic [34593250437](https://github.com/aither64/dev-workspace/actions/runs/34593250437)
  compiled Codex 0.154.0 from 11:18:29 to 12:19:40 UTC: Cargo reported 61 minutes
  10 seconds. Its complete build phase took 62 minutes 40 seconds. Both workspace
  package variants subsequently built and tested in about 64 seconds. The old
  host VM test script finished in 758.37 seconds while Codex was compiling.
- Organization [34593251321](https://github.com/vpsfreecz/dev-workspace/actions/runs/34593251321)
  reported 72 minutes 1 second for Codex compilation, versus 35.73 seconds for its
  migration VM test script.
- Canceled organization feature run
  [34604298687](https://github.com/vpsfreecz/dev-workspace/actions/runs/34604298687)
  confirms the same dependency was being rebuilt: Codex build phase began at
  13:27:48 UTC and was still compiling when canceled at 13:49:06 UTC.

The pinned upstream llm-agents revision
`d706bc302d3a7854659e3b5b5ad35270f7dcf8da` publishes its cache URL and key in
[flake.nix](https://github.com/numtide/llm-agents.nix/blob/d706bc302d3a7854659e3b5b5ad35270f7dcf8da/flake.nix#L3-L7).
Its [Binary Cache documentation](https://github.com/numtide/llm-agents.nix/blob/d706bc302d3a7854659e3b5b5ad35270f7dcf8da/README.md#binary-cache)
explicitly requires consumer configuration when used as an input. The workflow
now passes this configuration to `cachix/install-nix-action`:

```text
extra-substituters = https://cache.numtide.com
extra-trusted-public-keys = niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=
```

Verified the exact selected Codex output exists in that cache:

```text
/nix/store/8vfvwkn3biviq6lmyj1r886fqcd5lkjn-codex-0.154.0
```

`nix path-info --store https://cache.numtide.com --json <path>` returned the
same deriver built in baseline CI,
`/nix/store/h3imnwpas63vn69vjgmwqhqm57gx9hpl-codex-0.154.0.drv`, and a
510,289,704-byte NAR signed by `niks3.numtide.com-1`.
`nix store verify --store https://cache.numtide.com --no-contents --sigs-needed 1
--extra-trusted-public-keys <key> <path>` exited successfully. The successful
generic run's published log confirms that this exact output was copied from
`https://cache.numtide.com` at 13:49:14 UTC; the organization run confirms the
same cache hit at 13:50:17 UTC. No new cache service or token was needed.

## Superseded runs

The parent successfully canceled organization runs 34604298687 and 34606287021.
Generic cancellation returned HTTP 403, `Resource not accessible by personal
access token`, the previously documented limitation in
`notes/cross-project/2026-09-10-gh-actions-cancel-permission.md`. No credentials
were sought and no repeated cancellation attempts were made by the CI worker.
Current runs were preserved. Live logs were requested only after completion or
cancellation because running-job log URLs return HTTP 404.
