# Package A hosted RuboCop failure at ddc

**Feature-introduced linter/configuration regression; merge preparation remains
blocked on a narrow owning correction.** This is not the earlier broad hook
lint result, a packaged JSON/io-console problem or a hosted installation failure.
No source mutation, linter/test execution or CI rerun was performed for diagnosis.

Exact [RuboCop run48910806875/attempt1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48910806875/attempts/1),
workflow163773839, head`ddc4aad92e9817a64b4f83096e58e26554c34ec7`, job150425380545 `rubocop`,
is terminal FAILED. Job setup, checkout and Ruby/Bundler installation passed.
The authentic log records Ruby3.4.13 and resolved RuboCop1.75.8,
rubocop-ast1.54.0/rubocop-rspec3.7.0. At01:09:16–01:09:17UTC,
`bundle exec rubocop --parallel --force-exclusion` failed with exit2 before
source inspection/offense results:

```text
2026-12-12T01:09:17.5153125Z Error: unrecognized cop or department Naming/PredicatePrefix found in .rubocop.yml
2026-12-12T01:09:17.5153712Z Did you mean `Naming/PredicateName`?
2026-12-12T01:09:17.5238920Z ##[error]Process completed with exit code 2.
```

Exact fixed7786→ddc input comparison isolates one configuration-line change:
`.rubocop.yml:63` renames `Naming/PredicateName` to `Naming/PredicatePrefix`,
keeping `Enabled: false`. H v11 owner
`ebb7539b81fe51b738c603121cacdb2075993349` introduced it. The root Gemfile is
byte-identical to base and still declares `rubocop`, `~>1.75.0`; workflow,
`.rubocop_todo.yml` and `.ruby-version` also equal base. Hosted setup generated
its untracked root lock and selected1.75.8 according to that constraint.
Retained1.75.8 default config declares PredicateName and no PredicatePrefix,
consistent with the authentic failure/suggestion.

The same changed cop name already exists in published21f: it is a feature
lineage regression relative to fixed7786, not a new effect of the16-file Gems
refresh. No successful RuboCop result on base or correction is invented.
The failing bundled configuration has to be corrected under architect/lead
release before a clean merge-readiness claim; an unchanged rerun is unsupported.

Earlier local `overcommit --run` remains a separate FAILED65 observation:
169 style/lint diagnostics across116source blobs, all byte-equal published21f.
Its output contains no unrecognized-cop/PredicatePrefix/PredicateName error.
All12actual commit hooks passed. Those receipts do not prove compatibility of
hosted `bundle exec` with the changed configuration. Historical effective
RuboCop version was not captured in the broad-hook receipt; no claim that its
resolution equals hosted1.75.8 is made. Neither that broad scan nor unchanged
Ruby source justifies waiving this precise feature-owned configuration failure.

The next owner is architect0 for the smallest H-owned correction to the shared
linter/configuration contract, preserving the disabled predicate policy and
compatibility with the actual hosted bundle plus normal declared hook tooling.
This diagnosis does not choose a dependency upgrade, add a version probe,
normalize config or authorize broad lint cleanup. Current clean ddc/tree0940
and published refs stay frozen until release. A current-package clarification
was sent to architect0 with exact evidence; delivery receipt is retained.
Lead owns release/history/review/CI decisions; CONFIG prep can continue under
its separate scope. No other CI query or duplicate watcher was started; other
exact-head failures can be diagnosed when lead forwards them.

Raw authentic job log94010B SHA256
`1dc2175a942764c2dc20da6c80551e1c7d262d7b0ab337c645ed1bbc7480dacb`; diagnosis5941B SHA256
`3d1484e50b96a74f788fec74080bc0decc634ec0025c8fcab600835009dee8bc`. Raw run/jobs metadata, exact failed-step excerpt,
logged resolved lock, base/head mode+blob/content identities and the owning
one-line diff are retained under
`.gems/a-refresh-20261210/rubocop-ddc-48910806875-1/`.
The first `gh api` log read was refused by its terminal-escape output guard;
that failed read is retained. The documented `--allow-escape-sequences` capture
to the ignored raw file succeeded, without rerunning the job or modifying logs.
Source/index/ref/root/store/product remained unchanged; all read commands joined.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/
