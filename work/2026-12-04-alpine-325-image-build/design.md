# Alpine Linux 3.25 image: implementation and verification brief

Status: sufficient for implementation; lead accepted the one-repository boundary
and released execution to implementer0. Architect0 owns this brief; reviewer0
provides independent final review. No implementation blocker remains.

## Scope and evidence

Only `vpsadminos` changes. Its remote is
`git@github.com:vpsfreecz/vpsadminos.git`, and its default/integration target is
`staging`, confirmed with `git ls-remote --symref origin HEAD` on 2026-12-04 at
`7d55f313f9cfbc84105a6d9a7fccb8aa6f592803`. The image repository configuration is
`os/configs/image-repository.nix` in this same repository. Neither production
configuration repository requires changes or input updates.

Alpine's [release listing](https://alpinelinux.org/releases/) reports 3.25.0
released on 2026-12-03. The official
[x86_64 package directory](https://dl-cdn.alpinelinux.org/alpine/v3.25/main/x86_64/)
contains `alpine-base-3.25.0-r0.apk`, `alpine-release-3.25.0-r0.apk` and
`apk-tools-static-3.0.11-r0.apk`. The existing builder's
`http://mirror.fel.cvut.cz/alpine/v3.25/main/x86_64/APKINDEX.tar.gz` returned HTTP
200. Inspection of the official static-apk archive found the existing
`sbin/apk.static` and SHA256 signature layout, using the
`alpine-devel@lists.alpinelinux.org-6165ee59.rsa.pub` key already in the helper.
These are source-availability checks, not proof of a successful image build.

The immediately preceding release addition,
`0913244aae3b1dc9588c80b3ed3af490d40323d6`, establishes the intended two-file
pattern. `image-scripts/README.md` documents the shared build interface;
`tests/all-tests.nix` automatically discovers versioned image symlinks.

## Package and file ownership

Implementer0 owns the complete additive release package: application edits,
quick checks, one logical commit, feature publication, evidence, and follow-up
fixes. The lead owns acceptance, review invocation and approved integration.
Routine technical clarification is between architect0 and implementer0; material
design/scope deviations go through the lead. Implementer0 holds the lead's
exclusive edit/index/commit window; architect0 edits only this design document.

Use the registered session worktree at
`worktrees/2026-12-04-alpine-325-image-build/vpsadminos` and branch
`2026-12-04-alpine-325-image-build`, freshly based on `origin/staging`.
Deliver exactly:

- `image-scripts/images/alpine-3.25`: relative symlink to `alpine`, Git mode
  `120000`, matching existing versioned Alpine entries.
- `os/configs/image-repository.nix`: keep `3.20` through `3.24`; make `3.24`
  an empty version entry and add `3.25` with `latest` and `stable` tags.

Reuse the shared `alpine/config.sh`, `alpine/build.sh` and `include/alpine.sh`
unchanged. No copied builder, test registration, general helper refactor,
documentation expansion or dependency pin is needed for this additive release.
The image name must resolve to `DISTNAME=alpine`, `RELVER=3.25`, `ARCH=x86_64`,
`BUILDER=fedora`; existing vendor/variant defaults remain in effect. Exactly one
Alpine version owns each of the `latest` and `stable` tags.

## Compatibility, deployment and recovery

This changes image selection for future builds and new containers only. Existing
containers, older explicit versions, archive formats, APIs, protocols, schemas
and on-disk state remain compatible. There are no migrations or coordinated
running-node updates. The shared image builder continues to fetch packages from
the versioned release repository and verify apk keys/signatures as before.

Merge alone does not publish an image or activate production configuration.
A later image-repository build must consume source containing both entries and
successfully build/test 3.25 before its repository is published. No deployment,
image publication or machine activation is part of this package.

Source rollback removes the symlink/3.25 entry and restores both tags to 3.24.
If the image is subsequently published, moving repository tags back to a known
3.24 image affects future selection; it does not downgrade or delete existing
3.25 containers. Publishing or removing existing artifacts is a separate
operational action, not authorized by this brief.

## Acceptance and checks

Before final review, implementer0 performs these bounded quick checks using the
repository Nix environment and required hooks:

1. Verify symlink target and Git mode; compare the diff to the two-file scope;
   run `git diff --check`.
2. Run `bash image-scripts/bin/config image show alpine-3.25` and confirm the
   resolved builder/distribution/version/architecture above. Confirm the image
   appears in `bash image-scripts/bin/config image list`.
3. Evaluate the Alpine catalog with
   `nix eval --impure --json --expr '(import ./os/configs/image-repository.nix
   { config = {}; pkgs = {}; lib = {}; }).services.osctl.image-repository.vpsadminos.images.alpine'`
   (one shell command), checking retained versions and sole ownership of both
   tags by 3.25. Run the required Nix formatter/hook checks.
4. Confirm test discovery with
   `./test-runner.sh ls 'image-scripts/test@alpine-3.25'`. This lists the existing
   automatically generated case; it is not the long VM test. Handle unexpected
   expensive preparation through the normal monitoring/escalation rules.

Commit all intended changes and pass quick checks before reviewer0's final
independent review. Supply exact base/head, changed-file inventory, commands and
results, upstream availability evidence, and complete branch-history assessment
including an explicit no-migrations conclusion. Keep evidence in session records;
the existing project documentation already explains this unchanged mechanism.

After independent review, run the focused integration check:

```sh
./test-runner.sh test image-scripts/test@alpine-3.25
```

This is the existing VM test which builds Alpine 3.25 and runs the standard
osctl-image test suite. A successful test must identify the exact tested source
head and show the image-build and image-test result, not only test discovery or
an OS build. No broad distribution or full host suite is required by this diff.
The existing image-scripts GitHub workflow selects changed image symlinks; its
exact-head result can provide the same focused coverage when the lead accepts
that execution route. Automatic runs caused by feature publication should be
observed and reported rather than launching redundant runs.

Long verification remains a separate post-review phase. Use the installed
dev-session-monitor skill for native long checks or existing CI observation.
Expect package downloads and a VM build/run; keep logs in the existing evidence
record and stop after one passing focused result. If it fails, implementer0 owns
bounded diagnosis and the applicable correction before retry. Use normal binary
cache/substitution. Stop an unexpected local kernel build and investigate its
cache identity; this release does not justify a kernel build unless the expected
derivation has not yet been published by its responsible runner, with the
documented justification recorded. Do not expand this task into test-runner,
workflow or kernel changes without an established dependency and lead decision.

Open preparation: the final feature head and actual local/CI cache availability
will be known during execution. Neither changes the settled additive interface
or blocks implementation. Merge follows passing verification and fresh target
checks under the lead's approved integration procedure; this brief performs no
merge, deployment or session lifecycle action.
