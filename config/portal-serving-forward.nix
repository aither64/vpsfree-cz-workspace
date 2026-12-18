{
  servingSource,
  reconnectSource ? null,
  reconnectHistoryReaderSource ? null,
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
  reconnectRevision = "86886f4584320d95d4281029963e5d6ef895dd22";
  reconnectReaderRevision = "6eae40e839401e0d90d5556fbb4e0d7902006316";
  readerRevision = "1012e4d4d47657e1420882f27105b667c95d9ba7";
  writerRevision = "f8710c27fc7670f363ef8105ebdccbb4d3d69639";
  loadServing = source:
    (import (source.outPath + "/flake.nix")).outputs (source.inputs // {
      self = source;
      snajpagent = writerSource;
    });
  forward = loadServing servingSource;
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
  makeServing = app: reader: revision: pairedPackage: app.lib.mkPackageWithSnajpagent writerPackage {
    inherit pkgs teamConfig;
    portalServing = {
      inherit runtimePackage workspaceName workspaceRoot;
      historyReader = {
        package = reader;
        inherit revision;
      };
      freshManagedNew = true;
    } // pkgs.lib.optionalAttrs (pairedPackage != null) { inherit pairedPackage; };
    snajpagentTerminalAttachRevision = writerRevision;
    snajpagentCodexEnrollmentRevision = writerRevision;
    snajpagentManagedNewRevision = writerRevision;
    snajpagentGatewayTurnsRevision = writerRevision;
    snajpagentManagedSessionRevision = writerRevision;
    snajpagentNativeTeamRevision = writerRevision;
    snajpagentNativeTeamGoalsRevision = writerRevision;
    snajpagentNativeDirectRevision = writerRevision;
  };
  servingPackage = makeServing forward readerPackage readerRevision null;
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
    reconnectPackage = makeServing (loadServing reconnectSource) reconnectReaderPackage reconnectReaderRevision servingPackage;
  }
)
