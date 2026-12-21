# Check BPF timestamps in a real container

The host can load a tracing program whose timestamps lose precision inside a
container. In vpsAdminOS Linux commit `65feb0c6fad58`, `bpf_ktime_get_ns()`
rounds down according to the current task's user namespace. The default in
`os/modules/config/tunables.nix` is 5 ms. Read the actual quantum from
`/proc/sys/kernel/sysctl_unprivileged_bpf_time_adjust_nsec`. Keep that
protection in place.

Moving a host process into a nested container cgroup tests attribution but
leaves it in the initial user namespace. Test a real container as well. In
`./test-runner.sh test 'rtnl-hold#*'`, a BusyBox `ip link show` produced two
observations of zero duration in both hybrid and unified guests. The same
short call crossing a tick could measure 5 ms. Verify counts separately
from durations and allow one tick of uncertainty per measured interval.

See `work/2026-12-20-rtnl-hold-accounting/` and
`tests/suite/rtnl-hold/container.py` at vpsadminos `02fd5980d`.
