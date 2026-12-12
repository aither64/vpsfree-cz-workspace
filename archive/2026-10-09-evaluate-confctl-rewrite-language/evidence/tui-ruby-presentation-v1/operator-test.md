# Test the Ruby presentation correction

Leave the previous Nix development shell first so its PATH and registry binding
cannot select the old pair. From an ordinary shell:

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration-dependencies
nix develop --no-write-lock-file
```

The configuration feature head5915ef02 selects corecf257a53. Use the same
`confctl build` invocation you tried previously. The complete machine/input
list prints once into scrollback; the persistent view has Command, Build group
with the machine count, and Full log. A bold bordered Live view sits above the
progress rows. Confctl fields follow the existing color policy; child logs stay
plain. Building/Fetching/nix build replace the observed-start/step labels.

If the previous shell intentionally set NO_COLOR, auto color honors it. The
existing explicit --color=always option overrides it. This does not affect live
TTY admission or allow child-provided terminal styles.

Implementation, source review and automated evidence are recorded separately
from this operator walkthrough. No operator visual acceptance, live host/API
effect, merge, release or deployment is inferred. The session remains open.
