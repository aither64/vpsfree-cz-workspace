# Preserve the advertised prototype producer with external dependencies

Implementer4 retains Sol/xhigh/workspace_write; verify current/session/env/native/
live identity, applicable guidance and the current architect brief. Root supplies
this bounded direct implementation brief; no new design/abstraction is requested.

Immutable406 review is COMPLETE. Architect separately found the advertised
flake.packages.confctl-go-prototype -> experiments/confctl-go/package.nix builds
the full root with vendorHash=null despite final external imports. Its fixture
producer imports it. Root independently read both and selects an owning fix.
This was not included in the completed reviewer report; do not backdate a finding.

Work ONLY in confctl-dependencies-assembly, HEAD406bdaea74a90542cbd43b3df96dc0cd6a6dc079.
Own experiments/confctl-go/package.nix only. Import the existing shared ordinary
vendorHash from ../../nix/go-dependency-hashes.nix, as the normal producer does.
Keep the existing entrypoints, pname/version, source selection, CGO1, ldflags,
check behavior, wrappers and fixture tool substitutions unchanged.

Install selected upstream dependency licenses/NOTICE from licenses/go in this
producer too, using its existing confctl-go-prototype doc destination. Preserve
the three existing notice paths and add the two current compiled gen-data source
notices already installed by the normal producer (internal/core/gendata_prompt_linux.NOTICE,
internal/ui/gendata_prompt.NOTICE). No copied hash literal, second dependency
owner, generic package framework, string-patching another producer's script,
optional support probe or source/fixture/CLI change. Refer any unexpected need.

Imp3 concurrently owns only the prompt test correction. Do not touch/stage it,
other source/index entries, original WIP or accepted old refs/worktrees. Stage
only your one producer path. Keep common actual final hashes/manifests unchanged.

Declared nixfmt/check, Nix parse and working/staged whitespace are appropriate
quicks. A bounded evaluation of the resulting vendorHash/CGO/subPackages and
rendered postInstall (Bash -n) is allowed with the actual b8 locked caller and
final manifests; no Nix build/product/native test, hook, sign/commit/ref/network.
You may add a prototype attr ONLY to your existing evidence product selector for
later root acceptance, preserving the normal/dependency-only split. Do not build it.

Retain compact exact pre/post source/index/bytes/hashes and native quick streams/
argv/environment/status/duration under your existing API packaging evidence
directory with distinct remediation names. Freeze SOURCE_READY before takeover.
Root owns ordinary amend, later affected review/product build and history folding
into the actual earliest owning graph; don't claim prototype build acceptance.
