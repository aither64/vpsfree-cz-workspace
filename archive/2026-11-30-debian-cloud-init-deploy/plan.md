# 2026-11-30-debian-cloud-init-deploy

## Goal

user data deploy is failing in vpsadmin on vps with debian 13. captured transaction output shows this:

```
Output

Array

(

    [execute] => Array

        (

            [cmd] => osctl -j ct runscript --run-container --network 30411 /tmp/install-cloud-init20261130-1355769-bjjkro

            [exitstatus] => 100

            [error] => Reading package lists...

Building dependency tree...

Reading state information...

The following additional packages will be installed:

  cloud-guest-utils eatmydata eject gdisk libeatmydata1 libffi8

  libpython3-stdlib libpython3.13-minimal libpython3.13-stdlib libyaml-0-2

  lsb-release media-types netcat-openbsd python-babel-localedata python3

  python3-arrow python3-attr python3-babel python3-bcrypt python3-blinker

  python3-certifi python3-cffi-backend python3-chardet

  python3-charset-normalizer python3-configobj python3-cryptography

  python3-dateutil python3-fqdn python3-idna python3-isoduration

  python3-jinja2 python3-json-pointer python3-jsonpatch python3-jsonschema

  python3-jsonschema-specifications python3-jwt python3-markupsafe

  python3-minimal python3-oauthlib python3-referencing python3-requests

  python3-rfc3339-validator python3-rfc3986-validator python3-rfc3987

  python3-rpds-py python3-typeshed python3-uritemplate python3-urllib3

  python3-webcolors python3-yaml python3.13 python3.13-minimal sudo

Suggested packages:

  btrfs-progs python3-passlib xfsprogs python3-doc python3-tk python3-venv

  python-arrow-doc python-attr-doc python-blinker-doc

  python-charset-normalizer-doc python-configobj-doc python-cryptography-doc

  python3-cryptography-vectors python-jinja2-doc python-jsonschema-doc

  python-jwt-doc python3-crypto python3-openssl python3-socks

  python-requests-doc python3-brotli python3.13-venv python3.13-doc binutils

  binfmt-support

The following NEW packages will be installed:

  cloud-guest-utils cloud-init eatmydata eject gdisk libeatmydata1 libffi8

  libpython3-stdlib libpython3.13-minimal libpython3.13-stdlib libyaml-0-2

  lsb-release media-types netcat-openbsd python-babel-localedata python3

  python3-arrow python3-attr python3-babel python3-bcrypt python3-blinker

  python3-certifi python3-cffi-backend python3-chardet

  python3-charset-normalizer python3-configobj python3-cryptography

  python3-dateutil python3-fqdn python3-idna python3-isoduration

  python3-jinja2 python3-json-pointer python3-jsonpatch python3-jsonschema

  python3-jsonschema-specifications python3-jwt python3-markupsafe

  python3-minimal python3-oauthlib python3-referencing python3-requests

  python3-rfc3339-validator python3-rfc3986-validator python3-rfc3987

  python3-rpds-py python3-typeshed python3-uritemplate python3-urllib3

  python3-webcolors python3-yaml python3.13 python3.13-minimal sudo

0 upgraded, 54 newly installed, 0 to remove and 0 not upgraded.

Need to get 19.6 MB of archives.

After this operation, 93.5 MB of additional disk space will be used.

Get:1 http://ftp.cz.debian.org/debian trixie/main amd64 libpython3.13-minimal amd64 3.13.5-2+deb13u5 [863 kB]

Get:2 http://ftp.cz.debian.org/debian trixie/main amd64 python3.13-minimal amd64 3.13.5-2+deb13u5 [2225 kB]

Get:3 http://ftp.cz.debian.org/debian trixie/main amd64 python3-minimal amd64 3.13.5-1 [27.2 kB]

Get:4 http://ftp.cz.debian.org/debian trixie/main amd64 media-types all 13.0.0 [29.3 kB]

Get:5 http://ftp.cz.debian.org/debian trixie/main amd64 libffi8 amd64 3.4.8-2 [24.1 kB]

Get:6 http://ftp.cz.debian.org/debian trixie/main amd64 libpython3.13-stdlib amd64 3.13.5-2+deb13u5 [1959 kB]

Get:7 http://ftp.cz.debian.org/debian trixie/main amd64 python3.13 amd64 3.13.5-2+deb13u5 [757 kB]

Get:8 http://ftp.cz.debian.org/debian trixie/main amd64 libpython3-stdlib amd64 3.13.5-1 [10.2 kB]

Get:9 http://ftp.cz.debian.org/debian trixie/main amd64 python3 amd64 3.13.5-1 [28.2 kB]

Err:10 http://ftp.cz.debian.org/debian trixie/main amd64 sudo amd64 1.9.16p2-3+deb13u2

  404  Not Found [IP: 2001:718:1:1f:50:56ff:feee:127 80]

Get:11 http://ftp.cz.debian.org/debian trixie/main amd64 cloud-guest-utils all 0.33-1 [27.9 kB]

Get:12 http://ftp.cz.debian.org/debian trixie/main amd64 eject amd64 2.41.5-0+deb13u1 [61.1 kB]

Get:13 http://ftp.cz.debian.org/debian trixie/main amd64 gdisk amd64 1.0.10-2 [230 kB]

Get:14 http://ftp.cz.debian.org/debian trixie/main amd64 lsb-release all 12.1-1 [5912 B]

Get:15 http://ftp.cz.debian.org/debian trixie/main amd64 netcat-openbsd amd64 1.229-1 [42.5 kB]

Get:16 http://ftp.cz.debian.org/debian trixie/main amd64 python3-configobj all 5.0.9-1 [34.0 kB]

Get:17 http://ftp.cz.debian.org/debian trixie/main amd64 python3-markupsafe amd64 2.1.5-1+b3 [14.0 kB]

Get:18 http://ftp.cz.debian.org/debian trixie/main amd64 python3-jinja2 all 3.1.6-1 [107 kB]

Get:19 http://ftp.cz.debian.org/debian trixie/main amd64 python3-json-pointer all 2.4-3 [14.6 kB]

Get:20 http://ftp.cz.debian.org/debian trixie/main amd64 python3-jsonpatch all 1.32-5 [12.1 kB]

Get:21 http://ftp.cz.debian.org/debian trixie/main amd64 python3-attr all 25.3.0-1 [69.5 kB]

Get:22 http://ftp.cz.debian.org/debian trixie/main amd64 python3-rpds-py amd64 0.21.0-2+b1 [257 kB]

Get:23 http://ftp.cz.debian.org/debian trixie/main amd64 python3-referencing all 0.36.2-1 [23.7 kB]

Get:24 http://ftp.cz.debian.org/debian trixie/main amd64 python3-jsonschema-specifications all 2023.12.1-2 [9020 B]

Get:25 http://ftp.cz.debian.org/debian trixie/main amd64 python3-jsonschema all 4.19.2-6 [71.4 kB]

Get:26 http://ftp.cz.debian.org/debian trixie/main amd64 python3-blinker all 1.9.0-1 [12.6 kB]

Get:27 http://ftp.cz.debian.org/debian trixie/main amd64 python3-bcrypt amd64 4.2.0-2.1+b1 [211 kB]

Get:28 http://ftp.cz.debian.org/debian trixie/main amd64 python3-cffi-backend amd64 1.17.1-3 [93.4 kB]

Get:29 http://ftp.cz.debian.org/debian trixie/main amd64 python3-cryptography amd64 43.0.0-3+deb13u1 [942 kB]

Get:30 http://ftp.cz.debian.org/debian trixie/main amd64 python3-jwt all 2.10.1-2+deb13u1 [31.8 kB]

Get:31 http://ftp.cz.debian.org/debian trixie/main amd64 python3-oauthlib all 3.2.2-3 [95.6 kB]

Get:32 http://ftp.cz.debian.org/debian trixie/main amd64 python3-certifi all 2025.1.31+ds-1 [9652 B]

Get:33 http://ftp.cz.debian.org/debian trixie/main amd64 python3-charset-normalizer amd64 3.4.2-1 [128 kB]

Get:34 http://ftp.cz.debian.org/debian trixie/main amd64 python3-idna all 3.10-1+deb13u1 [43.0 kB]

Get:35 http://ftp.cz.debian.org/debian trixie/main amd64 python3-urllib3 all 2.3.0-3+deb13u2 [115 kB]

Get:36 http://ftp.cz.debian.org/debian trixie/main amd64 python3-chardet all 5.2.0+dfsg-2 [108 kB]

Get:37 http://ftp.cz.debian.org/debian trixie/main amd64 python3-requests all 2.32.3+dfsg-5+deb13u1 [72.2 kB]

Get:38 http://ftp.cz.debian.org/debian trixie/main amd64 libyaml-0-2 amd64 0.2.5-2 [52.5 kB]

Get:39 http://ftp.cz.debian.org/debian trixie/main amd64 python3-yaml amd64 6.0.2-1+b2 [136 kB]

Get:40 http://ftp.cz.debian.org/debian trixie/main amd64 cloud-init all 25.1.4-1+deb13u1 [661 kB]

Get:41 http://ftp.cz.debian.org/debian trixie/main amd64 libeatmydata1 amd64 131-2+b1 [7044 B]

Get:42 http://ftp.cz.debian.org/debian trixie/main amd64 eatmydata all 131-2 [7532 B]

Get:43 http://ftp.cz.debian.org/debian trixie/main amd64 python-babel-localedata all 2.17.0-1 [6050 kB]

Get:44 http://ftp.cz.debian.org/debian trixie/main amd64 python3-dateutil all 2.9.0-4 [79.4 kB]

Get:45 http://ftp.cz.debian.org/debian trixie/main amd64 python3-typeshed all 0.0~git20241223.ea91db2-1 [1530 kB]

Get:46 http://ftp.cz.debian.org/debian trixie/main amd64 python3-arrow all 1.3.0-1.1 [64.7 kB]

Get:47 http://ftp.cz.debian.org/debian trixie/main amd64 python3-babel all 2.17.0-1 [117 kB]

Get:48 http://ftp.cz.debian.org/debian trixie/main amd64 python3-fqdn all 1.5.1-2 [7592 B]

Get:49 http://ftp.cz.debian.org/debian trixie/main amd64 python3-isoduration all 20.11.0+git20211126.ae0bd61-2 [12.3 kB]

Get:50 http://ftp.cz.debian.org/debian trixie/main amd64 python3-rfc3339-validator all 0.1.4-2 [4060 B]

Get:51 http://ftp.cz.debian.org/debian trixie/main amd64 python3-rfc3986-validator all 0.1.1-2 [4884 B]

Get:52 http://ftp.cz.debian.org/debian trixie/main amd64 python3-rfc3987 all 1.3.8-3 [8884 B]

Get:53 http://ftp.cz.debian.org/debian trixie/main amd64 python3-uritemplate all 4.1.1-3 [10.6 kB]

Get:54 http://ftp.cz.debian.org/debian trixie/main amd64 python3-webcolors all 1.13-1 [15.3 kB]

Fetched 17.5 MB in 3s (5252 kB/s)

E: Failed to fetch http://ftp.cz.debian.org/debian/pool/main/s/sudo/sudo_1.9.16p2-3%2bdeb13u2_amd64.deb  404  Not Found [IP: 2001:718:1:1f:50:56ff:feee:127 80]

E: Unable to fetch some archives, maybe run apt-get update or try with --fix-missing?

error: executed command failed



            [status] => failed

        )



)
```

is nodectld running apt-get update before installing cloud-init?

can the user see this error somewhere, like a log in the vps?

please investigate.

## Affected repositories

- vpsadmin: nodectld cloud-init installation and transaction/API/WebUI error visibility.
- vpsadminos reference for `osctl ct runscript` output and focused test runtime.
- vpsfree-cz-configuration: generated staging/production node-side vpsAdmin pins,
  preserving the separate vpsAdmin services channel.

## Approach

Initial investigation answered installer refresh and error-visibility questions.
The user now requests investigation of similar problems on other supported
distributions and an implementation plan. Architect0 owns this investigation and
`design.md`; lead owns acceptance, tracking and the user response. The user
has now requested implementation of the revised non-fatal-refresh plan.

Acceptance: cite inspected revisions and source locations for package-index
refresh behavior, captured installer output, ordinary-user access and guest log
persistence. Distinguish source proof from unverified live-node state.

Plan acceptance: inventory every supported cloud-init installer package manager,
cite refresh semantics and compatibility constraints, recommend a narrow command
change set, preserve failure/seed/transaction behavior, and specify a single
implementation package with files, checks, deployment and recovery.

## Decisions

- Use the retained Full team roster without changes; narrow investigation needs
  one owner, not additional overlapping packages.
- User explicitly requires `apt-get update` before Debian/Ubuntu installation.
- Investigate Alpine/Chimera APK and all other existing distro paths before
  recommending additional refresh commands. No unrelated package upgrades,
  retry/logging changes or production operations.
- Preliminary accepted direction: leave normal DNF/Zypper automatic refresh and
  existing Arch `pacman -Sy` intact. Keep Gentoo repository synchronization
  operator-managed to preserve local repository changes. Preserve plain APT
  update compatibility with old supported images.
- Final accepted direction and implementation/verification brief: [design.md](design.md).
  Add `apt-get update || true` for Debian/Ubuntu and
  `apk update --update-cache || true` for
  Alpine/Chimera, each on a separate line before existing install arguments.
  Preserve every other installer branch. One source file and focused specs;
  implementation proceeds only under the user's subsequent implementation request.
- User correction: metadata refresh is non-fatal; always attempt installation
  after a failed refresh. Guard only refresh, preserving output and fatal
  installation failure. Gentoo stays unchanged.
- Implementation authorized by the user's "proceed with implementation".
  One complete implementation package, then committed-deliverable independent
  review and applicable verification/publication. No merge/deployment authorized.

## Compatibility and deployment

No schema, API or deployment change is executed in this planning phase. Design
must cover package-manager compatibility, refresh failure propagation, unchanged
seed-writing order and nodectld rollout/recovery scope.

## Documentation

Readers: reporting user and future maintainers. Preserve findings and limitations
in this session; no public product documentation change is part of the request.

## Testing plan

Targeted source and upstream documentation tracing establishes the plan. Design
will identify existing quick and integration checks for later implementation;
no build, test execution, CI run or live VPS operation is planned this turn.

## Approved integration and channel update

User directed: "ok, merge it. cancel the full CI workflows to save time. update
vpsadmin on staging/production channels in vpsfree-cz-configuration".
vpsadmin/master integrated exact reviewed31586a347 after focused integration
passed; fullCI cancelled. Configuration scope is generated flake.lock only using
pinned confctl channel update --commit for quoted{staging,production}, role
vpsadmin. Preserve all other inputs/mappings, including vpsadminServices.
Architect0 brief appended to design.md; implementer1 owns complete config bump.
No physical deployment authorized; configuration/master integration needs its
separate explicit direction. Review actual generated history/graph before
publication; no fullCI waits or broad machine builds for this mechanical update.
