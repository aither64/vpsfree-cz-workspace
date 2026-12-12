# Native verification invocation diagnosis

The first opt-in batch failed TestNativeWorkspaceReportingWarmUpgrade at its
provider restart ownership guard (line 358). ProviderRouting completed without a
reported failure; later consumer commands were not launched. Original log/result
are retained unchanged in reporting-native-check.log and
reporting-consumer-verification-result.json.

Cause is the lead-provided LIVE_SWITCH_CODEX path, not an observed source defect.
It selected /nix/store/jrsm1rzxm1ak23j1f2vn0lil9qgxblym-codex-package-0.163.0/bin/codex,
which is a makeWrapper shell script. The script execs the materialized native ELF
at the same package's libexec/codex/bin/codex. Native integration fixture
native_reporting_restart_guard.rb overrides provider_native_binary with
File.realpath(LIVE_SWITCH_CODEX), while require_provider_restart_safe! compares
/proc/PID/exe against it. realpath of a regular shell wrapper remains that wrapper
path, so comparison deterministically fails against the exec'd ELF. No failing
report delivery or source semantic comparison was reported.

Use the packaged actual native binary:
/nix/store/jrsm1rzxm1ak23j1f2vn0lil9qgxblym-codex-package-0.163.0/libexec/codex/bin/codex.
Its file type is ELF. This corrects only the verification invocation; no source,
wrapper, safety guard or ownership check is changed. A fresh one-operation
Luna/low watcher will rerun the two exact native tests under a new log, then run
the still-unstarted consumer checks/builds if they pass. Do not turn the failed
attempt into success or overwrite its evidence. Generic runtime/package and
exact-head CI success remain separate exact-input evidence.
