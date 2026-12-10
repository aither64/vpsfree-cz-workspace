# Preserve WebUI PNGs beyond native teardown

In the pinned vpsAdminOS/OsVm browser-test runtime, `Machine#pull_file` returns a
host path under the machine's `shared-dir/pull`. A successful transfer does not
make that file durable: `SharedDir#destroy` removes the shared directory during
normal native teardown. The PHP theme tests produced and logged ten successful
PNG transfers, yet no images remained when the completed run was inspected.

The owning vpsAdmin code is `tests/suite/webui-mock.nix`. Its bounded export now
keeps the existing ten-name allowlist, validates the returned transfer path and
immediately copies each PNG to the native test-state sibling `theme-visuals`,
outside SharedDir. It preserves descriptive basenames and requires matching
source/copy SHA256 hashes. The existing `.github/workflows/ci.yml` log upload
includes that directory before its ordinary cleanup; no cleanup bypass or
separate screenshot framework is needed.

The corrected source is vpsAdmin
`44be345f96006cdf5d5df8d5acb7db4289b19fd1`. In
[CI run 48641593091, attempt 1](https://github.com/vpsfreecz/vpsadmin/actions/runs/48641593091/attempts/1),
all ten PNGs were present in artifact `vpsadmin-test-logs-48641593091-1`
(`16458165331`) after teardown. Downloaded PNG hashes matched the CI source/copy
logs, and all ten actual images were viewed. Transfer logs or a passing upload
step alone would not have established that archive-content guarantee.

See the [current design](../../work/2026-12-10-php-webui-dark-theme/design.md#package-d-browser-behavior-and-evidence)
and [package evidence](../../work/2026-12-10-php-webui-dark-theme/package-d.md)
for the source owner, reviewed boundary and exact receipts. Native state still
needs a short private path; use the existing
[Unix socket path-length finding](2026-11-03-native-runner-unix-socket-path-length.md)
rather than moving descriptive session paths into the runner's socket tree.
