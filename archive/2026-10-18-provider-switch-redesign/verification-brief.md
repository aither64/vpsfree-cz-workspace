# Final stock-Codex verification brief

Only launch native integration after final independent findings are resolved or
explicitly accepted. No live socket, CODEX_HOME, subscription, model inference,
service restart or activation may be used. The unchanged native binary is:
/nix/store/jrsm1rzxm1ak23j1f2vn0lil9qgxblym-codex-package-0.163.0/libexec/codex/bin/codex
SHA256 5e538cfe7c25daf382afe195c08b2ffd24415b0cdd7f5456ec0cf1d277c3d1a5.
No downstream native patch/build override remains.

Reviewed dev-workspace candidate 2b96a3f44569fd9f5e5bba01e1c2c94a3f2a8fe8;
codex-web c064ce09cfcea8d8af6bf676635a53cd823f772c. Both clean and rebased
onto 7053012 / 56ec377. Shared exact-head CI 39142745669 already passed and
must not be rerun unnecessarily.

Resolve the fresh watcher from installed utilities.verification_watcher policy:
gpt-6-luna/low, full_access execution. Matching utility:
/home/aither/.local/state/dev-workspaces/profile/share/dev-workspace/agent-teams/utilities/verification_watcher-low.toml
Native name dw_91978c240a6a43c2168b5be643cb58668a0bdf42d703ed0e;
catalog digest bd3278a2715ea7377f94f9a2ef011b9c7cf0897994477222aa8f9760b7f59146.
Read /home/aither/.codex/skills/dev-session-monitor/SKILL.md, root and owning
repository AGENTS and environment/verification procedure before acting. This is
an assigned utility operation in the existing initiative, not a new team/session.

Operation 1 (fresh utility): run exactly:
bash /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/verify-stock-native.sh 2b96a3f44569fd9f5e5bba01e1c2c94a3f2a8fe8
It binds HEAD and uses isolated synthetic providers/histories. Keep
native-stock-final.{log,exit}. The test owns its one-minute context. Do not
invent a timeout based on quiet output. Report exit, elapsed, exact revision,
logs, bounded failure evidence and any still-running operation. No diagnosis,
source/tracking edits, retries, acceptance or nested agents.

Operation 2 (another fresh utility after publication): observe exact-head
application GitHub CI, saving full logs/status and failure evidence. The parent
publishes the branch and supplies the actual run ID. This includes package,
ordinary Go/Ruby/browser/pin checks and packaged archive/recovery/revival VM.
Do not rerun failed jobs. Only cancel superseded same-branch runs if explicitly
assigned; never cancel the current head or another branch.

The parent owns diagnosis, fixes, publication, review decisions and deployment.
No default-branch integration or activation is authorized. Preserve compact
verification evidence; disposable native homes are automatically cleaned up.
