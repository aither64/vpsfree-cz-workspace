# Equivalence of the deployed pin and integration successor

## Source identity

| Item | Exact identity |
| --- | --- |
| Repository / target | `vpsfreecz/vpsadminos-org-configuration`, `refs/heads/master` |
| Original reviewed base | `99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9` |
| Deployed configuration | `a754571a238879eeb4346bcc61b95e05e595c88d` |
| Refreshed master base | `6b0fd211549c2fa38cbd98d000949cf1a79135ed` |
| Integration successor | `6a00190129599fcaa1099a7ea54e89cbef15ac1a` |
| Shared committed tree | `aac3556acfdfa56261c15a8be5c8bed3d47c93f9` |
| Shared `flake.lock` blob | `24f1304d2315ae22402cd41fd8e96132e574aa24` |
| Shared `flake.lock` SHA-256 | `7dcf41a132f3bfca94cd6a1b54d4d5375207528b249a3f2dcd5c5c24752e28da` |
| Shared evaluated root source | `/nix/store/j9ggvnr26gmp6a7gnv2yvrbzz4zwkkzw-source` |
| Shared root source NAR hash | `sha256-g6X0PAJjfrRFLYOb+vZ6AT+SmMcBMed1PinDPVgAJlQ=` |

Both `git rev-parse <commit>^{tree}` results match, and `git diff --exit-code`
between the two exact commits succeeds. `git merge-base --is-ancestor`
confirms the refreshed master base precedes the successor. The new range has
six commits. The deployed and successor histories share the original base,
and the deployed commit is outside the successor ancestry. The withdrawn
`07094dd3733f0b2ceaa3ae478daa3c270c08a1ac` is outside this proof. The locked
input graph is identical to the graph used in the deployed generation. See
[the reviewed graph and input identities](configuration-review.md#input-identity)
and [the full history and migration inventory](configuration-review.md#integration-preparation-for-the-deployed-pin).

## Deployed artifacts and provenance

All 13 active toplevel paths in [final fleet acceptance](rollout.md#final-fleet-acceptance)
match the corresponding `PASS` entries in [the realized fleet receipt](closure-successor-fleet.log).
That receipt binds each exact derivation and realized toplevel to generation
`2026-12-13--17-32-09` and clean revision `a754571a238879eeb4346bcc61b95e05e595c88d`.
Receipt SHA-256 is `8e20675f81333f326af3acbb0674bfc7e3c883d1fe6204a97ba6d104816d95ba`.
An independent read-only builder-store query followed the deployed builder
derivation through `/nix/store/0w8ai1ajs84xnnla70yrn1pb28kdl6n7-etc.drv`
to `/nix/store/d294jdn94x65yy7bch7855mpg17b045i-etc-confctl-configuration-info.json.drv`
and confirmed the exact original revision and `revisionDirty = false` in
its schema-1 JSON text.

At confctl `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`,
`mk-confctl-outputs.nix` removes `self` from the `flakeInputs` passed to
cluster and system modules. Its `configurationSource` reads `inputs.self.rev`
for a clean flake, or `dirtyRev` and the dirty flag otherwise. The resulting
`configurationInfo` is passed to the system evaluator as a module argument
and a special argument. The `configuration-info.nix` module declares the
read-only `confctl.configurationInfo` option and renders the same value as
`/etc/confctl/configuration-info.json`. An anchored source search found no
other runtime consumer of the site revision or the generated file in the
reviewed site configuration, pinned confctl or the relevant NixOS and
vpsAdminOS modules. Confctl's option documentation uses a null specimen and
categorizes the option for display. Its deployment test and this initiative's
health probes read the JSON as a provenance assertion. Metadata from input
roles comes from the unchanged lock.
[Confctl source handling](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/nix/flake/mk-confctl-outputs.nix#L22-L45) · [Generated config-info](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/nix/modules/confctl/configuration-info.nix)

## Paired evaluation

The paired expression calls `builtins.getFlake` with explicit `ref` and
`rev` query parameters for both real commits in a disposable local clone.
It records the Git revision, cleanliness, root source NAR and source path,
and maps all `confctl.machineKeys` to their corresponding
`confctl.toplevel.<flakeKey>.drvPath` and `.outPath`.
The paired evaluation is registered under operation
`d03f9cee-72ca-4161-b5ba-e58b4f027306`. Evaluating writes derivation
descriptions to the workspace Nix store. It realizes no system closure
and leaves the builder, installed profiles and live guest metadata intact.

```sh
nix eval --offline --no-update-lock-file --no-write-lock-file \
  --option max-jobs 0 --option builders '' \
  --option allow-import-from-derivation false --json --expr "$paired_expression"
```

The comparison reads concrete derivations with `nix derivation show
--offline --option max-jobs 0 --option builders '' --stdin`, descending
only into differing input edges. It compares all native JSON fields,
including builder, arguments, environment, structured attributes, direct
source inputs, requested dependency outputs and output definitions. It
permits store-path substitutions only for paired derivation and output
identities and permits replacing only the exact Git `revision` field in the
config-info JSON for comparison. The raw derivations retain their true source
metadata. A three-node disposable real-derivation specimen verified both
revision-only acceptance and rejection of an unrelated builder change.

## Result

Watcher operation `d03f9cee-72ca-4161-b5ba-e58b4f027306` exited 0.
The deployed evaluation reproduced all 13 exact realized drv and output
pairs. The 40 differing derivation pairs comprise 13 system toplevels,
13 `etc`, 13 `activate` and one shared `etc-confctl-configuration-info.json`
leaf.

- Deployed leaf: `/nix/store/d294jdn94x65yy7bch7855mpg17b045i-etc-confctl-configuration-info.json.drv`.
- Successor leaf: `/nix/store/gicsrphwp3n44jkvbqvfj7vqc0jlnx4j-etc-confctl-configuration-info.json.drv`.

Both leaf JSON documents use schema 1 with `revisionDirty = false`. Their
only text difference is the true commit SHA. Every changed dependency chain
ends at that leaf. After mapping the paired store path identities and
normalizing that revision field in memory, all 40 native derivation JSON
objects compare equal. Unchanged dependencies keep their exact store paths.

The paired JSON SHA-256 is
`d65e5eaa000da3f0658f0c374cfa659859c8823dae404c137ed2cf34386a71aa`.
The comparison stdout SHA-256 is
`94139448477be9a3e89aad6b2c71bd4c6c9083afac9f9174931fe6e5dc3bdec6`.
The local replay is `python3 compare-drvs.py paired-6a00190129599fcaa1099a7ea54e89cbef15ac1a.json /home/aither/workspace/ai/vpsfree.cz/work/2026-12-13-nixos-26-11-upgrade/closure-successor-fleet.log`
from `/tmp/vpsadminos-26-11-equivalence.qsIpfw`.

Each successor derivation and declared toplevel has a different store path
from its deployed counterpart. The following are evaluation results. The
running fleet still reports clean revision `a754571a238879eeb4346bcc61b95e05e595c88d`
and the original installed paths. This establishes equivalent deployed
behavior for this exact source and lock pair, with different Git provenance
and the resulting store paths. Realization, deployment and remote integration
have their own evidence.

| Selector | Successor derivation | Successor declared toplevel |
| --- | --- | --- |
| `org.vpsadminos/int.builder` | `/nix/store/3y1ga8xdjk5qrxn4njhs5arlvaaxvi2i-nixos-system-builder-26.11.20261212.ff8c166.drv` | `/nix/store/jqpwkkvlnzwsc08jc4vrq6qjq68njpcp-nixos-system-builder-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.cache` | `/nix/store/yxn3x5f620c3za05kn2yyyrkd687jw5v-nixos-system-cache-26.11.20261212.ff8c166.drv` | `/nix/store/axfs8lzglqv415khji6l3hlgnhghblyy-nixos-system-cache-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.docker-registry` | `/nix/store/jhj3rs8ad41p92cxz51rjj8kja4dy8vb-nixos-system-docker-registry-26.11.20261212.ff8c166.drv` | `/nix/store/0d5bv10w7psy8k0zjam5lzk20c0y8avg-nixos-system-docker-registry-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner1` | `/nix/store/0ln6a1gmws385rh5n1sbvimhgbli97wh-nixos-system-gh-runner1-26.11.20261212.ff8c166.drv` | `/nix/store/jfa9fmvd5lp2krnph5mdzcvz0ah1my7y-nixos-system-gh-runner1-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner2` | `/nix/store/kwqk9b3y3hhw71c157j0i2qq8k6r0gx1-nixos-system-gh-runner2-26.11.20261212.ff8c166.drv` | `/nix/store/1av2g6w6avpwhgs2shsy2dwhk8v6z9k7-nixos-system-gh-runner2-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner3` | `/nix/store/21r23qa4gmw7hy199aap7jqy5nwf6xnb-nixos-system-gh-runner3-26.11.20261212.ff8c166.drv` | `/nix/store/ig7q969gzdham7b6b6yf1spncq7y2vfr-nixos-system-gh-runner3-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner4` | `/nix/store/68ya749lxcfn5mb2znmisn4wh79h0j9j-nixos-system-gh-runner4-26.11.20261212.ff8c166.drv` | `/nix/store/f5dx34vvkmqz1hc584k03s2zfq20jjni-nixos-system-gh-runner4-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner5` | `/nix/store/ayrwy05064l7hbm5gqqy63hy3cwmxkz4-nixos-system-gh-runner5-26.11.20261212.ff8c166.drv` | `/nix/store/5iz6zh63wnav3y15cmmkl2i9x50gd6ly-nixos-system-gh-runner5-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner6` | `/nix/store/sgirx13304jsmx8c88ws5pk6v4k65bvw-nixos-system-gh-runner6-26.11.20261212.ff8c166.drv` | `/nix/store/xmsx9c4jzvsvlw2kz1k8vv6iy1v83dd0-nixos-system-gh-runner6-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.images` | `/nix/store/lkm4iwx2i3si25y9w8mydw9w92yqg4dm-nixos-system-images-26.11.20261212.ff8c166.drv` | `/nix/store/08jqx35gfjqchgz0s5m52si63bi5pcx6-nixos-system-images-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.iso` | `/nix/store/vj4yj48fc4fg7sgxz54nnlzv3gb7kgdb-nixos-system-iso-26.11.20261212.ff8c166.drv` | `/nix/store/nh4gjbgdxz7z2jpk4rncwjb669w3djs8-nixos-system-iso-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.www` | `/nix/store/hjiqppirwfsw8jlalr1ah4dsmg6lwhyi-nixos-system-www-26.11.20261212.ff8c166.drv` | `/nix/store/m9xd43vcwghnm7yvapfkh6gmjyzjbnph-nixos-system-www-26.11.20261212.ff8c166` |
| `org.vpsadminos/proxy` | `/nix/store/6ivav7zjfsf6kpxbims7p27knk97psh6-nixos-system-proxy-26.11.20261212.ff8c166.drv` | `/nix/store/2p794cfdkkhfmxwjr0cliy1jj8cyyz8b-nixos-system-proxy-26.11.20261212.ff8c166` |
