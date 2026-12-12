# Build, tooling and helper checkpoint detail

Historical sequence and raw-receipt pointers; current status is in state.md.

## Current checkpoint — public build/status and tooling corrections

- Public Build/full StatusCLI is committed clean at24ec26b68a8a696b4a1e769f368927c56f76b10f
  with passing focused tests/vet/formatting and ordinary hooks (width advisories
  below80 remain). Reviewer0 new all-four/High review is active; MAIN held.
  Packet: delivery-build-public-review-packet.md.
- Deployment adapter committed clean a073851709fd05c5fd88bdbeab37f879547aab26,
  with exact unchanged accepted health dependency db9188b81c7fbd951eb2b594f8f0d48b62c9818b
  over accepted build576ed577. Reviewer1 all-four/High active; packet
  delivery-deploy-review-packet.md. Public routing/action fix remains imp3-owned.
- Tooling final438ca6e74714bc28133c3034baaab92ff6efcd38/tree7b82e19283fb31817988aafec7e864edb993d87e
  is clean after root prose pass and owning folds. Hooks cb0585ad, unchanged
  M6eb961521/docs0a8c148. Final normal hooks pass, exact released tree plus
  prose verified. T1 primary/sibling ownership and T2 native check tools CLOSED
  under direct step9 inspection/checks. T3 new immutable dependency contract is
  under reviewer2 affected all-four/High review; packet delivery-tooling-t3-review-packet.md.
  Synthetic and real719 installed fixtures remain inert until acceptance.
- Reviewer0 completed M2 all-four/High: no Blocking/Important; Advisory M2-A1
  StatusHandler Available-only registry validation fixed in two files; test
  fails before and CLI.094s/vet0 after. Root direct inspection + normal amend
  closes step9 at clean5bf31e93820ccbe71805aa88805e8bc1a04bac28. M2 accepted
  source unit, installed separate. Imp3 released to public retention/GC wiring
  from exact065a8c3 fourteen-path unit without replaying build576.
- Reviewer2 interim Important T3a: deleted/renamed/type-changed manifests can
  bypass selected-path callback. Imp5 owns bounded HEAD/Entries predicate plus
  exact four-manifest T-to-regular capture completion (architect-approved),
  existing-HEAD regressions and focused checks. Final438 review continues;
  no installed tooling checks until finding reconciled.
- IH-F1 is CLOSED by direct step9 inspection of the exact eleven-line guest
  dependency fix and passing static checks. Normal hooks/amend produced clean
  helper fixture 1ca6439b62357bdc0c5fd5b0ad9052dbea709661.
- Image-only build attempt1 stopped native1 after40.3977s on
  ksxql2vqw4qkdmwxmip05jqghbgwzirf-linux-6.18.43-modules-shrunk.drv.
  Inspection proves this is NixOS modules-closure.sh: modprobe/copy/nuke-refs/
  depmod over already-realized mg5bcbzgqhqvvvxp4i74id7jm4j5a2gz kernel modules,
  without kernel compilation. The broad log matcher was a false positive.
  A fresh watcher may retry with only this exact derivation exempted; other
  unexpected kernel derivations still stop. Original logs/status remain intact
  under /tmp/2026-10-09-evaluate-confctl-rewrite-language-installed-helper-run-v1.
- Image attempt2 stopped native1 after11.148s at initrd-linux-6.18.43.
  Derivation inspection identifies initrd packaging, not kernel compilation.
  The matcher accidentally accepted arbitrary prefixes before linux. Attempt3
  anchors the kernel name immediately after the store hash; it still stops true
  kernel derivations, with only the inspected exact modules-shrunk exception.
- Image attempt3 native0/143.616s, config and disk image realized. Actual
  guest system closure contains all six required helper/tool/source outputs
  (620paths), recorded guest-closure.json and guest-toplevel-requisites.txt.
  Generated config confirms sharedFileSystems={}, no extra disks and user
  network. Helper VM run is now selected through a fresh watcher, five examples
  only, source1ca pinned; no ordinary host helper operation is launched.
- Helper VM attempt1 native1/69.86s, completed test-result unexpected_failure:
  runner OsVm::Shell#prepare rejected its Unix socket path at113bytes (>108).
  No examples ran. Same image/source will be retried using short owned state
  directory /tmp/cctl-ih-v2; first evidence retained, no product source change.
- Reviewer1 interim Important D-A-F1 accepted: invalid reached health worker text
  returns empty report, losing known unstarted check identities/NotReached state.
  Imp2 corrected ordered unstarted rows and literal activation-path append,
  with real pre-fix failures and passing owning tests/vet/format/whitespace.
  Root inspected three-file delta and normally amended to clean
  a014b2e29d9fa47bc4c83df53dd4f4987baf2029. D-A-F1/F2 CLOSED step9; original
  a073 report retained. No new API/parser/scheduler/path policy; public routing
  and deploy.prepare action correction still pending after retention integration.
- Helper VM attempt2 PASSED native0/100.5895s, test-result expected_success;
  all five examples passed (script63.13s). Same1ca source/image, short owned
  state /tmp/cctl-ih-v2; raw vm-v2 receipts in image evidence root. No operation
  remains. This covers x86 helper fixture only, not finalCLI/site/aarch64.
- Tooling Important T3b accepted: new module cache was outside parent registered
  cleanup paths and default extracted dirs are0555. Imp5 uses existing owned
  gopath/pkg/mod plus standard -modcacherw alongside -mod=readonly; actual
  extracted-cache parent lifetime tests required. No schema/foreign-root relax.
- CURRENT719 previously successful native receipt now extracted verbatim to
  /tmp/confctl-delivery-sdk-proxy-hash-v1/actual-original-{tool-output,command-record}.json.
  Reviewer2 and parent both find9701 output/6r3drv absent now; cause unknown,
  no failed-realization claim. Dependency-only re-realization is now running with explicit output root/raw
  receipts /tmp/confctl-delivery-sdk-proxy-realize-v2. Current tool interface
  could not launch a fresh utility, so visible parent-monitoring fallback was
  announced once under monitor skill; representative installed execution remains
  pending source fixes. Original success8.9115s now independently read by reviewer2.
- Fresh rooted CURRENT719 dependency materialization native0/7.9256s, output
  again9701, result root /tmp/confctl-delivery-sdk-proxy-realize-v2/result.
  Parent verified directory and nix-store roots. Original native0 success
  (8.9115s), expected fakeHash native1, missing-later observation and fresh
  rooted native0 remain distinct; cause of prior absence is not asserted.
- T3b actual local-proxy cache lifetime regression exposed asynchronous Go
  telemetry recreating private config after cleanup. Proposed GOTELEMETRY=off
  is not accepted blindly: declared Go says non-settable/report-only and reads
  mode file. Architect is selecting documented go telemetry off ownership in
  private env after preflight; no generic chmod/cleanup or operator mutation.
- CURRENT719 proxy actually realized native0 at
  /nix/store/9701dawm4wjfzb2vdmq4bs0d6j9cawlp-vpsfree-confctl-ext-0.1.0-go-modules,
  hash sha256-DlJ/GcftQwG029Es278zjfrS1/fhWkzsNUzQKj5rhxk=.
  This is distinct from expected fakeHash discovery failure. Imp4/5 notified;
  final published SDK still requires final manifest/hash refresh.
- No VM execution, default integration, production operation or readiness claim.

