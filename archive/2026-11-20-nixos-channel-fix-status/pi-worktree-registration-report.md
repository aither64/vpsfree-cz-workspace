# Pi session: managed worktree registration rejected

**For:** `2026-11-11-pi-codex-migration`  
**Observed:** 2026-11-20, vpsFree.cz workspace, installed `dev-workspace-0.2.0` (`w4l3m40yw6iz8nv0p167j9a1v6birr57`)

From the active Pi session `2026-11-20-nixos-channel-fix-status`, `dev-session current` returned the expected slug. The session's portal manifest has `schema: 4`, `backend.kind: pi`, `backend.contract: 1`, and `creation.state: ready`.

```sh
dev-session worktree add 2026-11-20-nixos-channel-fix-status vpsfree-cz-configuration --as-is
```

The CLI exits 1:

```text
error: Pi/unsupported creation evidence requires full schema-4 validation, unavailable in this package: …/creations/2026-11-20-nixos-channel-fix-status.json
```

Expected: the managed command validates the ready Pi session, creates its project feature branch and worktree, and registers the repository in `portal.yml`. Observed: it rejects the creation record before making the worktree or branch. This blocks a one-time `nixos-stable` lock update; neither configuration repository was changed. No evidence indicates the creation record itself is corrupt. Please check whether the installed CLI path lacks the Pi schema-4 validator or whether managed registration is intentionally unsupported for this package.

Separate delivery blocker: the documented `dev-session communication list` and `communication allow` commands from the same Pi lead both returned `workspace-portal: session has no available lead`. The report was not sent or queued; this symptom was not diagnosed.

[Source session and reproduction details](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-20-nixos-channel-fix-status/)
