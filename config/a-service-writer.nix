{
  pkgs,
  appSource,
  runtimePackage,
  priorCommandPackage,
  workspaceName,
  workspaceRoot,
  defaultShell,
  recoveryViewer ? null,
}:

assert recoveryViewer == null || pkgs.lib.isDerivation recoveryViewer;

let
  fixtureRoot = "/home/developer/workspace";
  fixtureRuntime = "/nix/store/k4cyrpi5mq3miki7izpiic9mqlv1sjli-dev-workspace-0.2.0";
  fixturePrior = "/nix/store/nwxp0120n0898b4s9ry9vzm994qnpz2k-dev-workspace-0.2.0";
  inherit (pkgs.lib) escapeShellArg;
  companion = pkgs.callPackage (appSource + "/nix/a-service-writer.nix") {
    inherit runtimePackage workspaceName workspaceRoot;
  };

  priorHost = "${priorCommandPackage}/libexec/.workspace-host-wrapped";
  recoveryCommand =
    if recoveryViewer == null then "nil" else builtins.toJSON "${recoveryViewer}/bin/dev-session";
  checkRecoveryViewer = pkgs.lib.optionalString (recoveryViewer != null) ''
    test -x ${escapeShellArg "${recoveryViewer}/bin/dev-session"}
    test -x ${escapeShellArg "${recoveryViewer}/bin/workspace-portal"}
    ${pkgs.jq}/bin/jq -e \
      --arg name ${escapeShellArg workspaceName} \
      --arg root ${escapeShellArg (toString workspaceRoot)} \
      --arg runtime ${escapeShellArg (toString runtimePackage)} \
      --arg paired ${escapeShellArg (toString priorCommandPackage)} \
      --arg viewer ${escapeShellArg (toString recoveryViewer)} '
        .schema == 1 and .freshManagedNew == true and
        .workspaceName == $name and .workspaceRoot == $root and
        .runtimeRoot == $runtime and .pairedPackage == $paired and
        (.primaryPackage | type == "string") and
        (.recoveryPackage | type == "string" and test("^/nix/store/[a-z0-9]{32}-[^/]+$")) and
        (.recoveryPackage as $recovery |
          [$viewer, $runtime, $paired, .primaryPackage] | index($recovery) == null)
      ' ${escapeShellArg "${recoveryViewer}/share/dev-workspace/portal-serving.json"} >/dev/null
  '';
  operatorTools = pkgs.runCommand "vpsfree-cz-a-service-tools" { } ''
    ${checkRecoveryViewer}tools="$out/share/dev-workspace/session-tools"
    mkdir -p "$tools"
    {
      head -n 1 ${escapeShellArg priorHost}
      cat <<'RUBY'
    # frozen_string_literal: true

    load ${builtins.toJSON priorHost}
    require ${builtins.toJSON "${companion}/libexec/a-service-writer"}

    class SiteServiceWriter < DevWorkspaceHost::Host
      private

      def dispatch(argv, _program)
        command = argv.dup
        name = extract_workspace_option!(command)
        viewer = ${recoveryCommand}
        recovery = viewer && recovered_command?(command)
        if recovery || AServiceWriter.command?(command)
          entry = registry.select(name:, cwd: Dir.pwd, environment_name: @env['DEV_WORKSPACE_NAME'])
          if entry.fetch('name') == AServiceWriter::NAME
            if recovery
              unless entry.fetch('root') == AServiceWriter::ROOT
                raise DevWorkspaceHost::Error, 'the recovery viewer workspace root changed'
              end
              exec(viewer, *argv)
            end
            # The companion repeats selection and admits only the bound root and A.
            exec(${builtins.toJSON "${companion}/bin/dev-session"}, *argv)
          end
        end
        exec(${builtins.toJSON "${priorCommandPackage}/bin/dev-session"}, *argv)
      end

      def recovered_command?(argv)
        argv.first == 'attach' ||
          (@env['DEV_WORKSPACE_PAIRED_MANAGED_LIFECYCLE'] == '1' &&
           %w[archive delete revive].include?(argv.first) && argv.include?('--portal-authorized'))
      end
    end

    exit SiteServiceWriter.new.run('dev-session', ARGV)
    RUBY
    } > "$tools/dev-session"
    chmod +x "$tools/dev-session"
  '';

  toolPath = "${operatorTools}/share/dev-workspace/session-tools";
  serviceUnit = "workspace-auto-archive@${workspaceName}.service";
  scanOverride = pkgs.writeTextFile {
    name = "vpsfree-cz-a-service-scan-override";
    destination = "/share/systemd/user/${serviceUnit}.d/50-p43-guarded-scan.conf";
    text = ''
      [Service]
      ExecStart=
      ExecStart=${companion}/bin/workspace-auto-archive run-auto-archive %i
    '';
  };
in
assert
  if workspaceName == "fixture" then
    toString workspaceRoot == fixtureRoot
    && toString runtimePackage == fixtureRuntime
    && toString priorCommandPackage == fixturePrior
  else
    workspaceName == "vpsfree-cz"
    && toString workspaceRoot != fixtureRoot
    && toString runtimePackage != fixtureRuntime
    && toString priorCommandPackage != fixturePrior;
{
  inherit companion operatorTools toolPath scanOverride;

  # Use as the selected default workspace shell. The existing public command
  # and managed app package still own invocations outside this tool path.
  operatorShell = defaultShell.overrideAttrs (previous: {
    shellHook = (previous.shellHook or "") + "\n" + ''
      export PATH=${escapeShellArg toolPath}''${PATH:+:$PATH}
    '';
  });
}
