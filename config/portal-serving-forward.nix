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
  servingRevision = "b6e7286bd827735cb0320bcbbb0e1b60b29927de";
  readerRevision = "7e2248552a548dc5291e471ae941375d8b703bcd";
  writerRevision = "013582ae032b62ecdecdeb9f47a594e400010930";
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
