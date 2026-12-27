# Installed CLI continuation pilot

This disposable fixture follows [approved-nixalias1](../snajpagent-managed-attach-pilot-d9615ea5/run-approved-nixalias1/vm.log).
That guest passed installed authority, original-owner display, both lock
release checks and competing terminal refusal. Its CLI input reached the
synthetic gateway. The gateway refused six generation requests because
it required the initial host snapshot after both turns. The final
installed detach, cold history, reattach and drain still need proof.

The pinned native context builder omits an unchanged snapshot and appends
the developer continuation boundary. The exact packaged binary reproduced
the one-item second suffix on a disposable owner. The unchanged predicate
refused it. A bounded in-memory change then allowed two exact responses,
same-owner display and a clean detach with zero gateway refusals.
[Native snapshot builder](https://github.com/vpsfreecz/snajpagent/blob/283460013203ca4aa71ea4eaa07c40c139332ae3/src/context.c#L1399-L1437) ·
[Prior local proof](/tmp/snajp-cli-nixalias-trace.0pjYtOPQ/result.log)

## Scope and input identity

- Portal `d9615ea5f654b0bab94ded233918467489a79c19`, native
  `283460013203ca4aa71ea4eaa07c40c139332ae3`, Codex 0.175.0 and codex-web
  `662375a61c6dd1618a90571ee9f4a79db5c3aa93`. The lock and all input
  selectors match the failed run. [Pins](candidate-pins.json)
- Only the matcher in `src/probe.py` changes among the eight sealed
  inputs. The first turn still requires the full ordered snapshot. The
  armed CLI turn requires the exact unique current wire, permitted exact
  prior turn and sole developer continuation boundary. The gateway's
  request and count checks and every guest assertion remain in place.
  [Matcher diff](checks/continuation-matcher.diff) · [Seal comparison](checks/source-seal.diff)
- The seal SHA-256 is `cbcf156126f03159fd89dfffe8df1375e9e672bafc3f6ffbdb93518afd23de54`.
  [Eight-file manifest](source.sha256)
- The in-memory handler check reuses the actual matcher and request
  handler with the pinned native SSE fixture. Both valid responses pass.
  The controls cover duplicate or foreign wire, missing or reordered
  history, missing, extra or changed suffix, unarmed and extra requests,
  wrong bearer/model/path, and malformed body/framing. Refusals leave
  the accepted request counters unchanged. [Check](checks/check_gateway.py) · [Result](checks/gateway.log)

To reproduce the focused check from this directory:

```bash
PYTHONDONTWRITEBYTECODE=1 /nix/store/xqnbm0vgqcq9b1b54c80qj9s0qhbwa08-python3-3.13.15/bin/python3 \
  checks/check_gateway.py < /nix/store/vyig7yndqcip5i6vlfak2116kq6n0y18-source/tests/test_provider_https.py
```

The already tested Go overlay and the host and PTY probes have identical
bytes. Provider and redaction remain synthetic. The pilot checks the
pinned installed public CLI against the original managed owner and uses
the literal fixture history reader. Installed managed New grants,
protected history, and real provider access belong to separate proofs.

## Preflight and run

The watched `bash checks/preflight.sh` completed with status 0. The offline
dry run projected 1,496 derivations with substitutions disabled. The
cache-aware plan projects 63 builds and 19 substitutions, with 53.0 MiB
downloaded and 108.4 MiB unpacked. The pinned Linux 6.18.49 image is already
available, and both kernel fences passed. The locked graph, toolchain,
candidate and Web derivations match the prior failed run. Candidate
`n8spy116s6n48bwqwjyhyqhrqh654ki0` and Web
`x8l4ms3ycxrb22ni6b5anaz7zz6a1218` remain realized and registered at the
earlier two `approved-nixalias1` links. The pilot alone has a new
derivation `dpjz6v0xhdm19w9lwdk5spp6ib5kxvqp` and projected output
`a56f10d3qg3ag08hr9gahlxlfjzii4fp`. Estimate five to seven minutes for
the future command including preflight and the completed guest sequence,
subject to cache availability.
[Offline preflight](checks/preflight-exact-continuation1.log) ·
[Cache-aware plan](checks/cache-aware-plan.log) ·
[Locked input graph](preflight-exact-continuation1/input-graph.json) ·
[Exact derivations](preflight-exact-continuation1/derivations.txt)

The lead released this exact command from the pilot directory.

```bash
bash run.sh run approved-continuation1
```

The runner repeats the seal, graph and kernel checks before any
realization. It reserves a new `run-approved-continuation1/` result
directory and three new links under
`gcroots/managed-attach-d9615ea5-28346001-approved-continuation1-` with
suffixes `candidate`, `web` and `vm`. All four paths were absent
after preflight. Both earlier failed logs and seals remain intact.

## Installed result and retained outputs

The single `approved-continuation1` run passed. The runner exited zero
and QEMU cleanup completed. The guest script took 152.98 seconds. It
proved the installed CLI's original-owner display and second input,
both lock releases, stale and mixed refusal, competing terminal exit 3,
cold HTTP 200 with four stable rows during attachment and after detach,
same-owner reacquisition and exact drain with owner-loss refusal. The
synthetic gateway accepted two generation requests and two token
counts, with zero catalog queries or refusals.
[Guest log](run-approved-continuation1/vm.log) ·
[Actual derivations](run-approved-continuation1/derivations.txt)

On aitherdev the registered `approved-continuation1-candidate` and
`approved-continuation1-web` links retain outputs
`n8spy116s6n48bwqwjyhyqhrqh654ki0` and `x8l4ms3ycxrb22ni6b5anaz7zz6a1218`
until the protected browser comparison pair replaces them. After both
guest processes settled, the two identical `approved-nixalias1` links
and the empty `approved-continuation1-vm` result link were released.
Both run logs, the source seals, and the derivation records are retained.
[Root inventory and release](/tmp/snajp-cli-continuation-retention.uRQ7zz2v/release.log)
