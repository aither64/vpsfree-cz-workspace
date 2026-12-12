# Native fixture upload-topology repair — source only

Lead assigned a narrow repair after the
[failed five-case run](native-five-case-result-b82c0ebb.md). Production validation
and normal NewContext/observer/owner/HTTP composition remain unchanged. No native
retry, probe or version command ran during this package.

## Demonstrated cause and correction

The fixture selected workspace=`/tmp/wmn-*/` and
UserStateRoot=`/tmp/wmn-*/state`. Production paths are:

- web/server.go calls newLifecycleOperationStore(workspace, UserStateRoot).
- web/operation_store.go derives userstate.WorkspaceDirectory(stateRoot,
  "portal", workspace).
- web/uploads.go:initUploads appends uploads to that operation directory.
- uploads/store.go:129–134 refuses an absolute storage path equal to or nested
  inside the workspace. Its transaction also enforces a private directory.

Therefore the old fixture necessarily placed uploads inside its own workspace;
the error is a fixture path mismatch, not an unsupported native proof mode.
There is no separate upload-directory config field to override. Existing
web/server_test.go:newTestServerWithTrustedOrigins uses a different temporary
UserStateRoot, outside its temporary workspace; uploads/store_test.go uses
workspace/state sibling paths.

The ONLY source delta is eight added lines/one removed line in existing
maintenance_native_integration_test.go: allocate stateRoot with
os.MkdirTemp("/tmp", "wmns-") instead of root/state and register removal through
t.Cleanup. MkdirTemp creates an absolute private0700 directory. The workspace,
HOME/CODEX_HOME, native/provider/socket setup, model catalogs/five cases/sleep
schema and every assertion stay unchanged. Every existing consumer receives the
same stateRoot parameter; no production API/config/policy bypass is introduced.
Cleanup joins existing clients/owner before removing the separate state root.
Future run ownership reconciliation must retain both private /tmp/wmn-* workspace
and /tmp/wmns-* state roots; the failed b82 receipts remain untouched.

## Source/check identities

Failed run head b82c0ebb0eabfa40894094a887ecc1d9cf3eef94 is preserved as
`2026-10-28-workspace-deploy-speed-native-failed-b82c0ebb`.
Ordinary exact-path repair commit8a521c12cff09286ab8817f5f2955ebb8b89d936 is
preserved as `2026-10-28-workspace-deploy-speed-native-private-state-before-fold`.
Final clean HEAD `42f1711f9720b6f223155c9b6b02ee905ec31663`, tree
`c7991e19163d8cc9555002cf6ed5f9d296792734`.
Fixture SHA256 `2454254ed64ad681b51fa471445c70b9125051dd674ab76ac3fe1e2fb47d52c6`.

Repo Nix command
`nix develop --command bash /tmp/workspace-maintenance-private-state-quick-85949d77.sh`
passed exit0 in23.480s, with child-only DEV_SESSION_* scrub, short TMPDIR=/tmp
and absent provider catalog. The upfront `.sh/.log/.status/.elapsed/.source`
artifacts remain at that prefix. Commands:

```sh
gofmt -w portal/cmd/workspace-portal/maintenance_native_integration_test.go
go -C portal test -mod=readonly ./internal/web -run '^TestDraftUploadHTTPAndCreationOwnership$' -count=1 -v
go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^$'
git diff --check
```

The existing HTTP ownership test actually ran and passed (web package0.111s).
It constructs NewContext with the separate state-root convention, exercises
upload create/append/complete/read/creation ownership and asserts storage remains
outside the workspace. This checks the production setup boundary without native
execution; it does not establish that the full observer/native fixture now passes.
Tagged compile-only passed0.051s with expected `[no tests to run]`. Formatting
and whitespace passed. No new mirror test/framework or diagnostic gate was added.

Under runtime-git.lock, ordinary commit/hooks and interactive fixup
--no-autostash/--no-update-refs folded only this repair into native owning group
`a29adec43a4b7c5d3e13b1186ae3b48f06ea966c`. No conflicts, source intervention,
baseline/fetch or other history changes. No tests under the mutex. Final tree
equals prefold8a521c12 exactly; ordinary diff empty. Base d0, first five groups,
all five pins/full lock graph/clientb794, production and VM bytes unchanged.
VM/head42f1711f has a new parent; seven groups remain.

[Exact fix delta](native-private-state-fix.diff),
[before-fold identity](native-private-state-before-fold.json),
[final identity/full series](native-private-state-final.json),
[range-diff](native-private-state-fold.range-diff).
Migration/schema1/external-state provenance unchanged.

Ready for lead direct narrow inspection. Native and VM execution remain HELD;
there is no new acceptance result or automatic retry authorization. Earlier
failed native/source/status/process reconciliation and setup-handoff evidence
are retained. No product build/publication/deploy/integration/reservation or
session lifecycle action. Deployment approval withdrawn; session remains open.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
