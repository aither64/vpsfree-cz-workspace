{
  servingSource,
  reconnectSource ? null,
  reconnectHistoryReaderSource ? null,
  freshSource ? null,
  freshHistoryReaderSource ? null,
  freshWriterSource ? null,
  viewerSource ? null,
  viewerHistoryReaderSource ? null,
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
  reconnectRevision = "b5468ee666134c8cf1faa80cff4cc5e28633a253";
  reconnectReaderRevision = "a586eed756b80cd2291b182a0281193d72d3e8f1";
  readerRevision = "1012e4d4d47657e1420882f27105b667c95d9ba7";
  writerRevision = "f8710c27fc7670f363ef8105ebdccbb4d3d69639";
  freshRevision = "026e483159929e8c11ef8a1874e485a7b36a6d23";
  freshReaderRevision = "44faad01c1de2606bb5bccfb3d1af312ad897221";
  freshWriterRevision = "80ab8c2930d75b7ae40be18dd1e0aeaf15aa491e";
  viewerRevision = "e5ef3387829c7b681ea4673a754ebb844b17e23f";
  viewerReaderRevision = "31065cdb6929e100f8fedbf3d6314bf77723030a";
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
  makeServing = { app, writer, writerRev, reader, readerRev, pairedPackage ? null, primaryPackage ? null, useOwnWriter ? false }:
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
        // pkgs.lib.optionalAttrs (primaryPackage != null) { inherit primaryPackage; }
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
assert pkgs.lib.assertMsg (viewerSource == null || freshSource != null)
  "The viewer requires the existing fresh primary package.";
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
    freshPackage = makeServing {
      app = fresh;
      writer = freshWriterPackage;
      writerRev = freshWriterRevision;
      reader = freshReaderPackage;
      readerRev = freshReaderRevision;
      pairedPackage = servingPackage;
      useOwnWriter = true;
    };
    viewerReaderPackage = makeReader freshSource viewerHistoryReaderSource;
  in
  assert pkgs.lib.assertMsg (exactRevision freshSource freshRevision)
    "The fresh portal must match the pinned own-writer serving source revision.";
  assert pkgs.lib.assertMsg (exactRevision freshHistoryReaderSource freshReaderRevision)
    "The fresh portal requires the exact qualified forward strict and display reader.";
  assert pkgs.lib.assertMsg (exactRevision freshWriterSource freshWriterRevision)
    "The fresh portal requires the exact qualified corrected writer.";
  { inherit freshPackage freshReaderPackage freshWriterPackage; }
  // pkgs.lib.optionalAttrs (viewerSource != null) (
    assert pkgs.lib.assertMsg (exactRevision viewerSource viewerRevision)
      "The viewer must match the pinned serving source revision.";
    assert pkgs.lib.assertMsg (exactRevision viewerHistoryReaderSource viewerReaderRevision)
      "The viewer requires the exact qualified passive history reader.";
    {
      inherit viewerReaderPackage;
      viewerPackage = makeServing {
        app = loadServing viewerSource freshWriterSource;
        writer = freshWriterPackage;
        writerRev = freshWriterRevision;
        reader = viewerReaderPackage;
        readerRev = viewerReaderRevision;
        pairedPackage = servingPackage;
        primaryPackage = freshPackage;
      };
    }
  )
)
