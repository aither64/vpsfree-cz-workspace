# PXE package evaluation

Restore evaluation of the full confctl pxe tag, remove the stdenv.isLinux
warning and explain why staging runtime and PXE deployments could succeed.

Compare effective inputs in vpsfree-cz-configuration against the requested
pins, including the NixOS live image and carried production and staging
vpsAdminOS nodes. Identify the warning with fatal warnings and a trace.
Restore the intended channel lock through confctl, removing the host perf
version gate and keeping the maps fix with the selected kernel. Address any remaining warning at its source. Use a provider
branch before updating consumers if needed.

This is an evaluation repair. Preserve kernel derivations, state versions,
on-disk data, API and protocol contracts. No migration or coordinated runtime
restart is intended. Roll back using an earlier coherent source and lock.
Keep findings and verification for operators in state.md, with a project
comment only where there is lasting maintenance guidance.

Check the lock diff and revision selection, compare staging and production
derivations, evaluate the PXE set with warnings fatal, check relevant builds
and hooks and review final branches. Merge both defaults after verification per subsequent direction. No deployment.
