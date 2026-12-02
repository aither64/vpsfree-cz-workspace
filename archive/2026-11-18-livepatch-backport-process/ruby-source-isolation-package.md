# Ruby source isolation package B

Exact base `a0cca9d2237c421e2eb4e20bed4f3255e55badfd`; final head `014426ea6c0c385198ac51b82e2d9d72c68261a3`; tree `92f3cd207e10a47748dbba89bb3ea44f9ba9ce67`.
Branch `2026-12-02-vpsadminos-ruby-source-isolation`, registered worktree `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos-ruby-isolation`.
One logical commit: `ruby: isolate local gem and package sources`. Clean worktree; no publication or integration.

## Result and boundary

Complete per-gem subtrees plus validated explicit shared files now have fixed-name filtered sources. The vpsAdminOS caller retains root `.ruby-version`; nested layouts and independent `gemDir = "."` sources remain supported. Per-package definition roots also isolate Bundler Gemfile/lock inputs, with exporter `config.ru` explicitly retained. Existing AppArmor/freeze handling and all dependency/version inputs remain intact. No vpsAdmin/nodectld, manager, kernel, livepatch, pin or generated-gemset change.

The first switch from old whole-source packaging (or rollback) can legitimately change package paths and restart services. Unrelated subsequent changes preserve identities. Production restart policy and triggers were not changed.

## Focused evidence

- IFD-disabled direct checks cover all 13 gem subtrees, optional extra files, nested/root gemDir, genuine shared/gem byte changes and six invalid/missing shared-path cases.
- All 12 local application package drv/out identities equal across real unrelated OS configuration and unrelated source variants. Unrelated config changes the actual etc derivation.
- Full source variants are prepared before eval with only intended deltas: `osctld/lib/osctld.rb` comment, `.ruby-version` trailing newline, locked netlinkrb `lib/linux/constants.rb` comment. Exact delta/hashes: `.ruby-isolation-b/final-variants/{deltas,source-hashes,variants}.json`.
- The production Service/Services classifier reads real materialized run symlinks in a temporary tree. Restart sets: unrelated config/source `[]`; real gem/dependency edits `[osctld]`; shared bytes `[osctl-oomd,osctld]`. Unaffected svctl remains equal for gem/dependency controls.
- All 13 full subtree/gemspec manifests pass. libosctl/native, osctld/native and preserved ruby-lxc native extension load. Packaged osctl and osctl-exportfs help commands pass.
- Dry graph reduced to exactly 50 userspace/gem/check builds and 21 fetches (641.5 KiB / 43 MiB unpacked); all 50 actual builds equal that admitted set. No kernel/ZFS-builtin/kpatch/livepatch build. Initial broad receipt contexts were removed from metadata; real run paths retain their closure.
- Main realization exit 0 in 182.24s, drv `/nix/store/lb4yhkymf1bz5685avwv864a3mnpsa6r-ruby-source-gem-isolation.drv`, output `/nix/store/s1r4ai9qvyv7ar53n1p530q6kvqiv6qq-ruby-source-gem-isolation`. Final focused coverage check exit 0 in 2.574s after a one-check-only dry graph, drv `/nix/store/8jpsvxf9bhk58kih0z0g2v2xh3dz31mc-ruby-source-gem-isolation.drv`, output `/nix/store/qp6393dl8xm35i7zabvqkw4d750w5vnm-ruby-source-gem-isolation`.
- Registered flake check evaluates and its baseline package/service identities equal the materialized full-control check. Nixfmt, parse, Ruby syntax, focused RuboCop, global normal Overcommit run and final normal commit hooks all pass. Final commit has no hook warnings.

Commands/environment, complete stdout, classifiers and identity manifests are retained under `.ruby-isolation-b/`; exact receipt hashes are in `.ruby-isolation-b/final-packet.json`. `dependency-chain.json` proves changed real netlinkrb src/drv/out to changed osctld package and run path. No VM, node, CI, push, merge, reservation, service, socket or GC root was created. All operation tool sessions are terminal; retained Nix outputs/raw source variants are evidence/cache only.

The final unrelated source variant removes the real unused `os/configs/iso.nix` configuration file. Existence/absence assertions pass under IFD-disabled evaluation. It yields the exact already-passed final check derivation `/nix/store/8jpsvxf9bhk58kih0z0g2v2xh3dz31mc-ruby-source-gem-isolation.drv`, preserving all materialized runtime inputs/results without another build.

## History, migrations and review

Complete range `a0cca9d2237c421e2eb4e20bed4f3255e55badfd..014426ea6c0c385198ac51b82e2d9d72c68261a3` contains exactly one packaging/check/doc owner. The development commit was amended before publication to add focused coverage and wrap its message; no obsolete approach remains reachable in the range. No database or persistent-state migrations, pin/dependency/generated update streams, or supported migration rewrite. All outside paths equal the exact base.

Mandatory independent final review is next; suggested lanes: General, Architecture/repetition, Scope/proportionality and Risk/compatibility, including one-time rollout/rollback restart semantics. Keep B isolated until the lead sequences it after A. Existing switch-to-configuration VM regression and node deployment were not run/authorized by this package.

Documentation routing: source/dependency/restart contract and repeatable check instructions → vpsAdminOS maintainer reference/how-to → `docs/os/testing.md#ruby-source-package-isolation`; individual commands/hashes/results → this session receipt and ignored packet. Existing testing entry point remains authoritative.
