{
  servingSource,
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
  servingRevision = "287bb496f08e00a629a74cc5ff0fe166b4ac0d5e";
  readerRevision = "84b75f1f38b3da6f0d2172c58a992a6e0c2d34cb";
  writerRevision = "818e80c62557afc49fe7a10dd914990f54c2e908";
  servingFlake = import (servingSource.outPath + "/flake.nix");
  forward = servingFlake.outputs (servingSource.inputs // {
    self = servingSource;
    snajpagent = writerSource;
  });
  writerPackage = forward.packages.${system}.snajpagent;
  readerPackage = import (servingSource.outPath + "/nix/snajpagent-package.nix") {
    snajpagent = historyReaderSource;
    inherit system;
  };
  exactRevision = source: revision:
    builtins.isString revision
    && builtins.match "[0-9a-f]{40}" revision != null
    && (source.rev or null) == revision;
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
  inherit readerPackage writerPackage;
  servingPackage = forward.lib.mkPackageWithSnajpagent writerPackage {
    inherit pkgs teamConfig;
    portalServing = {
      inherit runtimePackage workspaceName workspaceRoot;
      historyReader = {
        package = readerPackage;
        revision = readerRevision;
      };
      freshManagedNew = true;
    };
    snajpagentTerminalAttachRevision = writerRevision;
    snajpagentCodexEnrollmentRevision = writerRevision;
    snajpagentManagedNewRevision = writerRevision;
    snajpagentGatewayTurnsRevision = writerRevision;
    snajpagentManagedSessionRevision = writerRevision;
    snajpagentNativeTeamRevision = writerRevision;
    snajpagentNativeTeamGoalsRevision = writerRevision;
    snajpagentNativeDirectRevision = writerRevision;
  };
}
