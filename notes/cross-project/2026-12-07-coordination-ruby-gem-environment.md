# Coordination commands inside project Ruby shells

During Linux6.12.121 integration, `dev-session coordination acquire` invoked
inside the vpsAdminOS Nix shell failed before admission: the selected runtime
used Ruby3.4.9 while project `GEM_HOME` exposed a json extension linked against
Ruby3.4.12. The error was a libruby incompatibility in json/ext/parser.so.

The ordinary runtime environment returned unknown-claim for the exact request,
proving no ownership had been created. Retrying the identical request outside
the project gem environment succeeded. Git merge/push and required hooks stayed
in the already prepared project Nix shell. Release/status also ran in the
ordinary runtime environment; no hook bypass or dependency rebuild was needed.

Keep coordination runtime calls separate from repository-specific gem variables
when their Ruby versions differ. Prepare the repository environment before taking
a claim, and reconcile exact claim status after an ambiguous failure before retry.

Evidence: `work/2026-12-06-vpsadminos-kernel-6-12-121/state.md`.
