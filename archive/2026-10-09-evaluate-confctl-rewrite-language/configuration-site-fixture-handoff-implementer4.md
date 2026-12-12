# Site pair handoff for root and implementer0

Read-only/preparation handoff. No pin, lock, SDK, vendorHash, source, build,
runtime, hook or commit action was performed for this handoff. Integrated core
`1aef3f54768f59637bfc2e79369906f762905ea2` is the lead-reported current fixture
consumer, not a published final SDK identity.

## Immediately usable immutable old-SDK pair

This is the actual accepted configuration `0c557149fd4e6e653cd876b16382559efbb548e4`
pair, built with Go1.26.8 and public SDK
`v1.0.1-0.20261010191747-719363dbce6d`. A fresh finite static read confirmed all
ten immutable source files match the operational registry. The executable and
registry are present; no program was executed.

| Component | Exact path / identity |
| --- | --- |
| Matching immutable source | `/nix/store/4saaigl8h3scvc3lhgm05ng1lipkyy1j-vpsfree-confctl-extension-source` |
| Site package | `/nix/store/m734477dmzyd7ci45vgj9wwgjw9v4cyr-vpsfree-confctl-ext-0.1.0` |
| Site executable | Package `/bin/vpsfree-confctl-ext`; 2471432 bytes, SHA256 `c4811ab6ae4c5504621f19aaae9f1c024805ce4d6e321268c433e3725b5c5118` |
| Package derivation | `/nix/store/2wa6fgbz5hpfahk4cs8bs88vhfnrf8fi-vpsfree-confctl-ext-0.1.0.drv` |
| Operational registry | `/nix/store/k9bs4xba66vl7g8cjrzppy2c5ncgksx2-confctl-extension-registry.json`; 1989 bytes, SHA256 `16ecb98179fb82e810453190b3b2cb3aad95ddddf404e19a532d0f00224f0c2d` |
| Registry derivation | `/nix/store/m1fql4q90qpm0pwskk3smjqhlg1spkk7-confctl-extension-registry.json.drv` from the accepted build record |

Authority: `evidence/stage2-c-configuration-package-acceptance.json`; current
static receipts `6343e4` and `fa1e9f`. The registry declares schema1/protocol1.0,
`vpsfree.netboot` / `netboot.rediscover` and `vpsfree.runtime-kernels` /
`runtime.update`, `runtime.prepare`. It binds the same ten finite files in
`extensions/registry.nix`. It must be used with the matching source, not the
currently modified preparation worktree.

For a later imp0-owned fixture, copy this finite source into an already selected
disposable configuration directory. Set `CONFCTL_EXTENSION_ROOT` to that copy's
physical path and run the supplied installed CLI from there, with
`CONFCTL_EXTENSION_REGISTRY` equal to the exact operational registry above.
Create fixture state directories/data only in the disposable copy. No production
configuration, real SSH/Nix operation or shared hooks are part of this route.

The core-owned tagged site conformance tests accept this exact executable through
`CONFCTL_TEST_SITE_EXECUTABLE`. The commands below are preparation data, not runs
performed by imp4. From the selected core fixture source:

```sh
CONFCTL_TEST_SITE_EXECUTABLE=/nix/store/m734477dmzyd7ci45vgj9wwgjw9v4cyr-vpsfree-confctl-ext-0.1.0/bin/vpsfree-confctl-ext \
  go test -tags=siteconformance ./internal/core \
  -run '^Test(KernelErrorValueRetainsPriorAndAbsentKeys|KernelFailureDetailsUseCompletionOrder|NetbootRealLiteralServiceConformance)$' -count=1
go test ./internal/core \
  -run '^Test(ActualCLIBoundRegistryHelpAndFailures|BoundRegistryCloneAndFiniteSources)$' -count=1
```

These existing tests supply temporary state and fake services/SSH themselves.
They do not establish installed CLI routing, real deploy action propagation or
shell selection; imp0's installed route owns those cells.

## Current prepared source, still old SDK

Worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration`.
HEAD remains published `0c557149fd4e6e653cd876b16382559efbb548e4`; exactly three
unstaged candidates are retained:

| File | Bytes / SHA256 at this read |
| --- | --- |
| `flake.nix` | 6868 / `340b22a465a96df540f9340cd0e40afcff2673ca150e184db49e420137901e5d` |
| `extensions/default.nix` | 1861 / `8c2c04ba15676b66fce3417d9aa49566ebfeb35c5a202106e1253dccd2144da3` |
| `extensions/internal/site/protocol_test.go` | 18454 / `4763b032eea0717946b1fa7ed2fc4aad8a8812574be42097427b9d24ad212a68` |

The other seven bound files match the old pair, including unchanged SDK manifests:
go.mod SHA256 `7d15cc548673f169e601f928ec6d75e02aed33004568eee28a6c484f2a134d86`;
go.sum SHA256 `5829394661dd3a38b579d15ab46cba087c77316807ec80f2cf24c7776c8ab7c4`.
The public module's checksum is
`h1:0m9lfz/WupZNrNtzR32JrEmf5y1KGHlyRN3qJDY9drA=` and its go.mod checksum is
`h1:7DPDEtyyh6HeQ/0d+/xnIxjWXKqW5TSsdVl1I6hwGis=`.

The application still uses vendorHash
`sha256-MpAABlGxZ0PcTpdiKVAwcrmfi+367zuuu3WH5ipsg/4=`. Its separately realized
current719 file proxy is
`/nix/store/9701dawm4wjfzb2vdmq4bs0d6j9cawlp-vpsfree-confctl-ext-0.1.0-go-modules`,
hash `sha256-DlJ/GcftQwG029Es278zjfrS1/fhWkzsNUzQKj5rhxk=` (lead-reported native0).
This proxy is not a built site executable or operational registry.

Lead's ordinary evaluation returned native0 in 3.168s. Its exact expression,
invocation/status and stdout/stderr are under
`/tmp/confctl-current-site-selectors-v1/` as `selectors.nix`, `selectors.json`,
`selectors.stdout` and `selectors.stderr`. Imp4 read those actual records and
performed only a finite static presence/source check (`ccb32c`):

| Current three-file candidate component | Exact evaluated path / current state |
| --- | --- |
| Finite source root | `/nix/store/i5bzzp725kqdlbxd03dac328496nq276-vpsfree-confctl-extension-source`; present, all ten files equal current prepared source |
| Module source | Source root `/extensions`; present |
| Site package | `/nix/store/0bz696pvn8il52j76y9rzkqdw9hcrh9z-vpsfree-confctl-ext-0.1.0`; absent, not realized |
| Package derivation | `/nix/store/xl2y1y260ikvi3g8r5lwlwrrzxkkiqkd-vpsfree-confctl-ext-0.1.0.drv`; present |
| Operational registry | `/nix/store/v4n8nnwdfn70y9myrhm7nr5vyb0iiyd0-confctl-extension-registry.json`; absent, not realized |
| Registry derivation | `/nix/store/irp7abr51g9h89k6a4jqc8f4hlc7qnqn-confctl-extension-registry.json.drv`; present |
| Fixture template | `/nix/store/q6pnmphm66r9dzg7xy30havs97hrz4vf-confctl-extension-fixture-template.json`; present, 734 bytes, SHA256 `632e7848824bca20f69ebeddd8b071d8a95b03b5398606afef770cf973bc27a4` |
| File proxy | `/nix/store/9701dawm4wjfzb2vdmq4bs0d6j9cawlp-vpsfree-confctl-ext-0.1.0-go-modules`; present |
| Current proxy derivation | `/nix/store/qgvm5pnwa3qcmvlhl42s01xjpygqy5vn-vpsfree-confctl-ext-0.1.0-go-modules.drv`; present |

This is evaluation and static availability only. No current candidate package or
registry realization/runtime acceptance is claimed. It uses the exact same
configuration caller Nixpkgs source, Go1.26.8 and existing Ruby overlay described
below. Root is forwarding the already usable old pair to imp0.

The current candidate's exact Nix selector is the direct owned producer import,
using the already resolved caller package set; it does not require selecting the
old flake's incomplete normal shell. For a later root-owned identity evaluation:

```nix
let
  pkgs = import /nix/store/1ffpr0yhnxfkyj467rjjxfzsmc9564qb-source {
    system = "x86_64-linux";
    overlays = [ (_final: prev: { ruby = prev.ruby_3_4; }) ];
  };
  site = import /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration/extensions/default.nix {
    inherit pkgs;
    configSrc = /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration;
  };
in {
  source = toString site.moduleSource;
  package = toString site.package;
  packageDrv = site.package.drvPath;
  registry = toString site.registry;
  registryDrv = site.registry.drvPath;
  fixtureRegistryTemplate = toString site.fixtureRegistryTemplate;
  proxy = toString site.goModuleProxy;
}
```

This expression is reproducibility DATA, not a new selected evaluation/build.
Lead used the equivalent current-lock input import in its actual expression.
The source field is the `extensions` subdirectory; its parent is the matching
finite configuration source for the operational registry. Do not reuse the old
registry with changed source. The empty-binding fixture template remains a
private test input, never operational authority.

If lead later selects realization for imp0's current719-candidate cell, these are
the exact output requests (unexecuted preparation DATA):

```sh
nix build --no-link --json \
  '/nix/store/xl2y1y260ikvi3g8r5lwlwrrzxkkiqkd-vpsfree-confctl-ext-0.1.0.drv^out' \
  '/nix/store/irp7abr51g9h89k6a4jqc8f4hlc7qnqn-confctl-extension-registry.json.drv^out'
```

Only after that selected realization can imp0 use the new executable with its new
registry and a disposable copy of source `i5bzzp...`. A fresh watcher owns the
uncertain-duration build; no such build or runtime was launched by this handoff.

## Finite acceptance and final dependency boundary

Existing preparation quicks passed with declared configuration Go1.26.8 against
public SDK719: site test0.589s (`0a521d`), vet0 (`4fe36e`), no dependency edits.
No rerun, build or runtime action is needed merely to send this handoff.

Imp0's finite installed cases remain: matching-copy help/registry and stale-source
refusal; default-switch and nondefault deploy.prepare with original names/options
and fresh metadata before fake later effects; ordered netboot/runtime state,
carried/manual filtering, decline and partial failure. Hook tests use only the
selected immutable proxy/toolset and a standalone disposable repository, never
the operator cache or this checkout's shared hooks.

The final new SDK version/checksums, core input revision, application vendorHash,
new-SDK proxy hash and matching built package/registry **remain unassigned** until
lead's cleaned, reviewed and published core handoff. Do not call current719
backward compatibility a final-new-SDK adoption result. No intermediate dependency
commit, lock edit, local replace or internal/core dependency is authorized.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
