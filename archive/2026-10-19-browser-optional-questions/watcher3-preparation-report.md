# Coordinator preparation report

Observed at 2026-10-19T20:55:57+00:00.

Preparation is terminal. `preparation.exit` is `75`; `system-prepare.exit` is `75`. `profile-prepare.exit`, `profile-prepare.log`, and `profile-prepare.json` are absent. `system-prepare.json` is empty.

Bounded system preparation evidence:

> error: git failed: Preparing worktree (detached HEAD 1c7bce32)
> Problem loading 'Gemfile': Could not find overcommit-0.73.0, rubocop-1.75.8, rubocop-rspec-3.7.0, csv-3.3.6, mail-2.9.1, rubyzip-3.7.0, json-2.21.2, language_server-protocol-3.17.0.6, parser-3.3.12.0, regexp_parser-2.13.1, rubocop-ast-1.50.0, unicode-display_width-3.3.0, net-imap-0.6.8, net-smtp-0.5.2, prism-1.9.0, unicode-emoji-4.3.0, date-3.6.0, net-protocol-0.4.0 in locally installed gems
> Try running:
> bundle install --gemfile=Gemfile

Exact heads from `final-inventory.json`:
- codex-web: `641907fb3afa2977050fe61331f9a3411c091245`
- dev-workspace: `987a01b164c8309ff80a8018ac62794ff4acf440`
- workspace: `61509b1944435b1e12f2ecd029630749521dc727`
- vpsfree-cz-configuration: `1c7bce32dbcbb5a32c6aaa304c7579ddeaa7853f`

## Updated observation

After the earlier exit 75 state disappeared and `preparation.pid` changed to 1747753, the new observed system preparation completed with `system-prepare.exit=0`. `system-prepare.json` now records a prepared package and artifact for `vpsfree:aitherdev`, covering configuration head `1c7bce32dbcbb5a32c6aaa304c7579ddeaa7853f` and dev-workspace head `987a01b164c8309ff80a8018ac62794ff4acf440`. `profile-prepare.exit` is not yet present; `preparation.exit` is not yet present, and the process in `preparation.pid` is still running. This is not coordinator preparation completion yet. No activation occurred or was attempted by this watcher.

## Final preparation result

The current preparation attempt (PID 1747753) completed with `system-prepare.exit=0`, `profile-prepare.exit=0`, and `preparation.exit=0`. The PID file timestamp was 22:57:59 local and the overall exit file timestamp was 23:08:31 local, for about 10m32s. `profile-prepare.log` records “Codex App Server protocol contract is compatible”, “local semantic observation protocol contract passed”, and “compatible Codex: 0.163.0”. `profile-prepare.json` reports prepared artifact `sha256:dd7ce74080b5616af7a817362e30cd837d922631391a58e3efce1832091e9375`, candidate package `/nix/store/635c6m9rx4ad28dxy82v31rak5dq1chp-dev-workspace-0.2.0`, and expected profile token `508669d8eb26674a96ac88f8bdc90783b9f0bded95917529b7d3ed79b28b7b02`. This records preparation output only; it makes no acceptance decision. The earlier observed attempt with PID 1732419 exited 75 and has bounded evidence above.
