{
  servingSource,
  servingRevision,
  historyReaderSource,
  runtimePackage,
  runtimeRoot,
  workspaceName,
  workspaceRoot,
}:
let
  system = "x86_64-linux";
  pkgs = servingSource.inputs.nixpkgs.legacyPackages.${system};
  readerRevision = "8cdfd1b90bde3577a178b431115b861a3c7bfe00";
  readerPackage = import (servingSource.outPath + "/nix/snajpagent-package.nix") {
    snajpagent = historyReaderSource;
    inherit system;
  };
in
assert pkgs.lib.assertMsg (
  builtins.isString servingRevision
  && builtins.match "[0-9a-f]{40}" servingRevision != null
  && servingRevision == "13f35d34b9fadd345a520874811c78376d44fd3c"
  && (servingSource.rev or null) == servingRevision
) "The portal serving source must match the selected Git revision.";
assert pkgs.lib.assertMsg ((historyReaderSource.rev or null) == readerRevision)
  "The passive history reader requires the exact selected Git revision.";
assert pkgs.lib.assertMsg (toString runtimePackage == runtimeRoot)
  "The portal serving declaration requires the original runtime output.";
{
  inherit readerPackage;
  servingPackage = servingSource.lib.mkPackage {
    inherit pkgs;
    portalServing = {
      inherit runtimePackage workspaceName workspaceRoot;
      historyReader = {
        package = readerPackage;
        revision = readerRevision;
      };
    };
  };
}
