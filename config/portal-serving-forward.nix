{
  servingSource,
  reconnectSource ? null,
  reconnectHistoryReaderSource ? null,
  freshSource ? null,
  freshHistoryReaderSource ? null,
  freshWriterSource ? null,
  historyReaderSource,
  writerSource,
  runtimePackage,
  runtimeRoot,
  workspaceName,
  workspaceRoot,
  teamConfig,
}:
let
  system = "x86_64-linux";
  pkgs = servingSource.inputs.nixpkgs.legacyPackages.${system};
  servingRevision = "87ee3da424eda945c8fed197e4ecd5133f1bb2a6";
  reconnectRevision = "d61d083d2ba02272f2f2391e266ed9d8776f4f82";
  reconnectReaderRevision = "c12f5d7182c46583340bbb43c295fb6fddc74ea3";
  readerRevision = "1012e4d4d47657e1420882f27105b667c95d9ba7";
  writerRevision = "f8710c27fc7670f363ef8105ebdccbb4d3d69639";
  freshRevision = "e177fb7f8bfa834df6055694d1e2a6b8431474f2";
  freshReaderRevision = "fb235d24be1d323b2654a353806270376499ee89";
  freshWriterRevision = "4b807ecf82496e2460489300ac34350e788a5008";
  loadServing = source: nativeSource:
    (import (source.outPath + "/flake.nix")).outputs (source.inputs // {
      self = source;
      snajpagent = nativeSource;
    });
  forward = loadServing servingSource writerSource;
  writerPackage = forward.packages.${system}.snajpagent;
  makeReader = source: reader:
    import (source.outPath + "/nix/snajpagent-package.nix") {
      snajpagent = reader;
      inherit system;
    };
  readerPackage = makeReader servingSource historyReaderSource;
  reconnectReaderPackage = makeReader reconnectSource reconnectHistoryReaderSource;
  exactRevision = source: revision:
    builtins.isAttrs source
    && builtins.isString revision
    && builtins.match "[0-9a-f]{40}" revision != null
    && (source.rev or null) == revision;
  makeServing = { app, writer, writerRev, reader, readerRev, pairedPackage ? null, useOwnWriter ? false }:
    app.lib.mkPackageWithSnajpagent writer {
      inherit pkgs teamConfig;
      portalServing = {
        inherit runtimePackage workspaceName workspaceRoot;
        historyReader = {
          package = reader;
          revision = readerRev;
        };
        freshManagedNew = true;
      } // pkgs.lib.optionalAttrs (pairedPackage != null) { inherit pairedPackage; }
        // pkgs.lib.optionalAttrs useOwnWriter { useOwnWriter = true; };
      snajpagentTerminalAttachRevision = writerRev;
      snajpagentCodexEnrollmentRevision = writerRev;
      snajpagentManagedNewRevision = writerRev;
      snajpagentGatewayTurnsRevision = writerRev;
      snajpagentManagedSessionRevision = writerRev;
      snajpagentNativeTeamRevision = writerRev;
      snajpagentNativeTeamGoalsRevision = writerRev;
      snajpagentNativeDirectRevision = writerRev;
    };
  servingPackage = makeServing {
    app = forward;
    writer = writerPackage;
    writerRev = writerRevision;
    reader = readerPackage;
    readerRev = readerRevision;
  };
in
assert pkgs.lib.assertMsg (exactRevision servingSource servingRevision)
  "The forward portal serving source must match the selected Git revision.";
assert pkgs.lib.assertMsg (exactRevision historyReaderSource readerRevision)
  "The forward passive history reader requires the exact selected Git revision.";
assert pkgs.lib.assertMsg (exactRevision writerSource writerRevision)
  "The forward writer requires the exact qualified Git revision.";
assert pkgs.lib.assertMsg (toString runtimePackage == runtimeRoot)
  "The forward serving declaration requires the original runtime output.";
{
  inherit readerPackage writerPackage servingPackage;
}
// pkgs.lib.optionalAttrs (reconnectSource != null) (
  assert pkgs.lib.assertMsg (exactRevision reconnectSource reconnectRevision)
    "The reconnect portal must match the pinned serving-only source revision.";
  assert pkgs.lib.assertMsg (exactRevision reconnectHistoryReaderSource reconnectReaderRevision)
    "The reconnect portal requires the exact qualified passive display reader.";
  {
    inherit reconnectReaderPackage;
    reconnectPackage = makeServing {
      app = loadServing reconnectSource writerSource;
      writer = writerPackage;
      writerRev = writerRevision;
      reader = reconnectReaderPackage;
      readerRev = reconnectReaderRevision;
      pairedPackage = servingPackage;
    };
  }
)
// pkgs.lib.optionalAttrs (freshSource != null) (
  let
    fresh = loadServing freshSource freshWriterSource;
    freshWriterPackage = fresh.packages.${system}.snajpagent;
    freshReaderPackage = makeReader freshSource freshHistoryReaderSource;
  in
  assert pkgs.lib.assertMsg (exactRevision freshSource freshRevision)
    "The fresh portal must match the pinned own-writer serving source revision.";
  assert pkgs.lib.assertMsg (exactRevision freshHistoryReaderSource freshReaderRevision)
    "The fresh portal requires the exact qualified forward strict and display reader.";
  assert pkgs.lib.assertMsg (exactRevision freshWriterSource freshWriterRevision)
    "The fresh portal requires the exact qualified corrected writer.";
  {
    inherit freshReaderPackage freshWriterPackage;
    freshPackage = makeServing {
      app = fresh;
      writer = freshWriterPackage;
      writerRev = freshWriterRevision;
      reader = freshReaderPackage;
      readerRev = freshReaderRevision;
      pairedPackage = servingPackage;
      useOwnWriter = true;
    };
  }
)
