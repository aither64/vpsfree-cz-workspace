Message ID: imp2-generator-setup-20261015-a

Root watcher command (not executed by implementer2):

```sh
python3 /home/aither/workspace/ai/vpsfree.cz/work/2026-10-09-evaluate-confctl-rewrite-language/evidence/dependency-generator-implementer2-v1/setup-commands.py
```

Uses the exact already evaluated generator/hook environment exports, without executing shellHook. Root/server GEM_HOME is this worktree's .gems; client-go uses clients/go/.gems, with this same worktree's root gems plus declared Ruby store gems on GEM_PATH. No other worktree/session gems. Root bundle uses the flake's explicit NIX_ENFORCE_PURITY=0 for prism; other installs retain declared settings. Ordinary ignored Gemfile.lock creation is expected. No framework/dependency/source/ref edit is in this batch.

After setup, root's serialized normal hook commands under root_env are bundle exec overcommit --install and bundle exec overcommit --sign. Signing/committing remains root-owned; no hook bypass. Custom HaveapiI18n runs root bundle exec rake i18n:health.

The existing clients/go/spec/spec_helper.rb starts a real disposable Ruby server before all integration examples. Root should watcher-own the focused generated integration example and any broader specs; implementer2 will supply its exact selector after source completion.

Root selected and completed its own install-bundles.py route (receipt dependency-implementation-root-v1/bundle-setup-status.json). Do not run setup-commands.py again; it remains an unexecuted proposal. Installed server/client gems share clients/go/.gems in the new tree, while root hook gems use .gems.
