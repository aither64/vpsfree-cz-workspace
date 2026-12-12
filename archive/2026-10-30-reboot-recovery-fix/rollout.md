# Reboot recovery rollout

Deployment and integration completed; machine claim released. User authorized the fix, aitherdev deployment,
integration after verification, and continuation of three named sessions.

Before: system/profile both
/nix/store/r4rd3qyn52z1bipbln8kdh43mjd2wb1k-nixos-system-aitherdev-26.05.20261026.718f670;
application /nix/store/d97nazmvhm2a2m3jn8ichid4ksannliq-dev-workspace-0.2.0.

Targets: codex-web d3a29bee90ef00a08816920408c596152339a637;
runtime f05f50eed6dbfa2794502653176f0bbbbf20f1fa;
workspace 1deb88301418722ed1aebeaa2bebafd9b2e007d8;
configuration f9a6996153daec9e20a3feb58e05981b5907ef7b.

After independent review: build composed profile and aitherdev configuration;
run relevant package/boot tests and inspect exact-head CI. No host kernel source
or configuration changes are intended. Stop an unexpected local kernel build.
Run candidate read-only observations on the three cold retained sessions before
activation. Acquire aitherdev only near activation, preserving all other holds.
Confctl dry activation and no-reboot switch retain automatic rollback; verify
both live system and system profile. Switch the user-profile application with
exact session identity and held claim. Recover forward if interrupted; preserve
journals and exact original attempt rather than clearing state.

Verify portal/router/coordinator, unchanged Codex endpoint generation where
applicable, and all three retained observations. Ordinary resume restores exact
terminals; portal Continue uses its durable request ID, existing queue/goal and
saved settings. Verify active status and a new lead turn without inspecting or
editing unrelated work. Requested sessions:

- 2026-10-24-vpsadmin-haveapi-upgrade
- 2026-10-30-linux-cve-review
- 2026-10-30-oomd-abuse-policy

Integrate exact reviewed branches into master using one short repository claim
at a time. Preserve feature refs and unrelated shared records. Release the
machine after verified deployed lineage is integrated. Leave this initiative
open; neither completion nor handoff authorizes archival.

All four verification commands exited zero; runtime CI 41137347714 is successful
at exact f05f50ee (fast, archive and creation jobs). Boot VM completed its full
script successfully in 275.97 seconds after the package build. Its assertion
traces are intermediate wait_provider_result polling predicates, which retry
until the desired terminal condition; the driver rejects unexpected terminal
results. The fixture provider rejects native model-refresh query parameters
with 403, while its intended provider endpoint checks succeed. These are not
failed final assertions and require no test rerun.

Confctl selected built generation 2026-10-30--23-52-28 for dry activation and
no-reboot switch, with normal auto-rollback retained. Execution log is
system-deploy.log; exit status will be system-deploy.exit.

Final executed result: system deployment and application switch both exited zero.
Both system profiles resolve to
/nix/store/n1j80kcr11sj01v8l594flc7jmir048a-nixos-system-aitherdev-26.05.20261026.718f670.
Application generation 215 selects the candidate rxn2q52znanqmvjwkdilfj24yrg95jpq.
All services are active and Codex/tmux PIDs 1906/1917 remain unchanged.

All four target heads above were fast-forwarded and remotely proved at master.
Each short repository claim was released after its remote proof. Machine claim
2ab59c0b-617e-4b9b-b741-ef3925a063d4 was verified held, then released at
2026-10-30T23:01:27Z after system/profile and integrated-lineage verification.

HaveAPI and Linux CVE were ordinarily resumed and explicitly continued through
the portal's durable requests. Both now report active execution, with native lead
turns inProgress (IDs in state.md). At this initial rollout OOMD remained held. The proposed helper archival was
superseded by the user clarification and the subsequent identity-only terminal
restoration fix. No archival or manual identity repair was performed.
