# Runner2: final ten-input validity decision

Read-only decision check completed within the three-minute bound, starting
2026-11-30T07:39:42Z and retained 2026-11-30T07:40:36.333742+00:00. Exactly the accepted
preparation packet's ten missing direct output paths were queried once.
Strict known-host/BatchMode SSH used the established root route, with FQDN and
UID0 assertions before the query. The Nix reader was offline with substitution
explicitly disabled. No other output, derivation, workload or config was queried.

Result: **one present, nine missing**. Root's diagnostic cannot be declared
input-ready from runner2's retained paths. This read alone does not establish
that a native dry run could leave only the chosen diagnostic to build. It
establishes nine exact outputs still need restoration/admission; their future
substitutability was not queried. No dry run, derivation add, copy, substitute,
build, evaluation, root mutation or remote execution was attempted.

## Present content identity

`/nix/store/y2x4lg1q7cxywr1ikxiwxshckgh4q7z4-stdenv-linux`

- NAR hash: `sha256-quQUcIyp5A4GkQhzC2WqXqhP6lLKxML/ds1QXabD6QU=`.
- NAR size: `61296` bytes.
- Deriver: `/nix/store/zmsngr5aqfxfy7awpjrwv1wnligdc2i5-stdenv-linux.drv`.
- References: 30, fully retained in `path-info.stdout.json`.
- Signature authority: `cache.nixos.org-1`; complete public signature retained.
- SHA256 of this canonical JSON record: `8111e77de534cbf9b699a6a39ad9ce4212e93e6b6b866e44371f5265cc1d8be3`.

## Missing exact paths

- `/nix/store/54sgk66hshpwzasiga1m8jxl5m1iws3b-closure-info`
- `/nix/store/8hl5gsvmcxkwjmx2mnybgp8kp83ijk6x-nixos-system-nixos-26.05pre-git`
- `/nix/store/nar9yf56v9178ryw7mwiclgl2zb5bpdf-parted-3.7`
- `/nix/store/prikdfmxfqcni948zwkfwlkarzma4sdv-util-linux-2.42.4-dev`
- `/nix/store/ah39f354021dkdvicwf862jwlp3kxk48-vm-run`
- `/nix/store/fnclb98w51v8vavz5gil1k294rvg1md4-gptfdisk-1.0.10`
- `/nix/store/9pv8933wrs8d7mk1fsf3hmkk6vjzldcy-e2fsprogs-1.47.4-dev`
- `/nix/store/96ngmx1gmbmpmf1v773gyrqkg8fbqgj1-closure-info`
- `/nix/store/rv0pkyf8pk6r42pdx5dm6b83dwslm4kk-nixos-system-nixos-26.05pre-git`

The query returned exit0 with JSON null for these nine paths and corresponding
`don't know how to build these paths` diagnostics. Exit0 is not treated as
validity for null entries. The existing `--json` format deprecation warning
changed no result; no repeated query was made.

## Exact query and receipts

Remote query argv:

```text
["nix", "path-info", "--json", "--offline", "--option", "substitute", "false", "/nix/store/54sgk66hshpwzasiga1m8jxl5m1iws3b-closure-info", "/nix/store/8hl5gsvmcxkwjmx2mnybgp8kp83ijk6x-nixos-system-nixos-26.05pre-git", "/nix/store/nar9yf56v9178ryw7mwiclgl2zb5bpdf-parted-3.7", "/nix/store/prikdfmxfqcni948zwkfwlkarzma4sdv-util-linux-2.42.4-dev", "/nix/store/ah39f354021dkdvicwf862jwlp3kxk48-vm-run", "/nix/store/fnclb98w51v8vavz5gil1k294rvg1md4-gptfdisk-1.0.10", "/nix/store/9pv8933wrs8d7mk1fsf3hmkk6vjzldcy-e2fsprogs-1.47.4-dev", "/nix/store/y2x4lg1q7cxywr1ikxiwxshckgh4q7z4-stdenv-linux", "/nix/store/96ngmx1gmbmpmf1v773gyrqkg8fbqgj1-closure-info", "/nix/store/rv0pkyf8pk6r42pdx5dm6b83dwslm4kk-nixos-system-nixos-26.05pre-git"]
```

Full strict SSH argv and source-manifest hash: `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.runner2-input-validity.gc0mt_jb/command.json`, SHA256
`4c4d3e48a43df9c005aba9c8e416ddeaebc3ac7da857ab3f84eec152aeb39181`.
Raw path-info JSON SHA256 `cce86d0006de6ed70a65c2455c95764e886ec52033caaf6cee7da83500a3320a`;
stderr SHA256 `37f4940a2c29de7710cb55cf9ec0ca7461fdc814cb87ac2d136a935708fb97e2`.
Partition SHA256 `0a27e47c3c63f596fb8890e9864321b89d95236f9f22eb61cb98ad410f9dbe15`.
The raw packet is verified Git-ignored/untracked. All SSH/client subprocesses
are terminal; source call `bc44ae` completed exit0. No owned running session or
watcher remains. Stop condition is the completed ten-path list; no additional
runner read or mutation followed. Capacity is available; root owns the next
input/disposition decision.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
