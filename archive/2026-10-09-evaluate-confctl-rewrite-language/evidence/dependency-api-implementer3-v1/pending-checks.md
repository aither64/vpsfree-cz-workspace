# Owning checks after root supplies the actual generated dependency

All commands below are proposed and were NOT executed by implementer3. Root
selects the actual public module, declared tools and offline materialization.
No local replace, old assessed module pin or fabricated version is permitted.

Known finite owning selection (cold compile duration needs root watcher):

    go test -count=1 -timeout=60s ./internal/gendata
    go test -count=1 -timeout=60s -run '^(TestGenDataCore.*|TestGenDataCommand.*|TestGenDataLinuxPromptComposition|TestGenDataDeliveryMainHelpAndErrors|TestGenDataDeliveryMainTLS)$' ./internal/core
    go vet ./internal/gendata ./internal/core

The package tests include disposable local TLS listeners and total-body-budget
cells. Public core TLS/actual prompt selections use their existing owned fixture
mechanisms. Root must choose any native/PTY selection separately; no native,
full-module, Nix, package, installed, race or integration run occurred here.

Check the revised generated action methods and namespace serialization first.
If the real API differs from the agreed CallRaw contract, diagnose against the
actual source and adapt the finite caller, without restoring a descriptor engine
or inventing a transport/context substitute.
