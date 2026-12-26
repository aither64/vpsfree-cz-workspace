{
  description = "vpsFree.cz development workspace policy and records";

  inputs = {
    nixpkgs.follows = "vpsfree-dev-workspace/nixpkgs";
    vpsfree-dev-workspace = {
      url = "github:vpsfreecz/dev-workspace/13cb192d2679b3bd41c526ccd904f14357b9e862";
      inputs.dev-workspace.url = "github:aither64/dev-workspace/a11457e4ef250d000b94c1b32b0663ad150d665c";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      vpsfree-dev-workspace,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      workspaceSource = pkgs.lib.cleanSourceWith {
        src = self;
        filter =
          path: _type:
          let
            relative = pkgs.lib.removePrefix "${self}/" (toString path);
          in
          relative != "work" && relative != "archive";
      };
      presets = import ./config/model-presets.nix;
      startingPolicy = pkgs.writeText "daybreak-starting-preset.json" (presets.policy true);
      teamConfig = import ./config/agent-teams.nix;
      providerFallbackConfig = import ./config/provider-fallback.nix;
      piModelConfig = builtins.fromJSON (builtins.readFile ./config/pi-models.json);
      piProviderConfig = builtins.fromJSON (builtins.readFile ./config/pi-providers.json);
      piDirectModelConfig = builtins.fromJSON (builtins.readFile ./config/pi-direct-models.json);
      piDirectProviderConfig = builtins.fromJSON (builtins.readFile ./config/pi-direct-providers.json);
      piWorker = vpsfree-dev-workspace.inputs.dev-workspace.packages.${system}.pi-worker;
      siteConfig = {
        kb = {
          cz = {
            url = "https://kb.vpsfree.cz";
            tokenPath = "/home/aither/.codex/codex-kb-vpsfree-cz-aither-key";
            stagingUrl = "http://kb-cs.aitherdev.int.vpsfree.cz";
            stagingPasswordPath = "/home/aither/.codex/codex-kb-staging-cz-aither-password";
          };
          org = {
            url = "https://kb.vpsfree.org";
            tokenPath = "/home/aither/.codex/codex-kb-vpsfree-org-aither-key";
            stagingUrl = "http://kb-en.aitherdev.int.vpsfree.cz";
            stagingPasswordPath = "/home/aither/.codex/codex-kb-staging-org-aither-password";
          };
          stagingUsername = "aither";
          stageContainerctl = "/run/current-system/sw/bin/kb-staging-containerctl";
        };
        clusterDefaults = {
          vpsadmin = ./config/vpsadmin-devcluster.json;
          vpsadminos = ./config/vpsadminos-devcluster.json;
        };
      };
      package =
        ((vpsfree-dev-workspace.lib.mkPackage {
          inherit pkgs siteConfig teamConfig;
          coordinationConfig = import ./config/coordination.nix;
          machineIdentityConfig = import ./config/machine-identity.nix;
          integrationConfig = import ./config/integration.nix;
        }).override
          (previous: {
            inherit piProviderConfig piDirectProviderConfig providerFallbackConfig;
            piModelConfig = {
              providers = piModelConfig.providers // piDirectModelConfig.providers;
            };
            extensions = previous.extensions // {
              skills = previous.extensions.skills // {
                update-codex = "${workspaceSource}/skills/update-codex";
                update-nixos-release = "${workspaceSource}/skills/update-nixos-release";
              };
            };
          })).overrideAttrs (previous: {
            postInstall = previous.postInstall + ''
              install -Dm444 ${startingPolicy} "$out/share/dev-workspace/daybreak-starting-preset.json"
            '';
          });
    in
    {
      packages.${system} = {
        default = package;
        vpsfree-dev-workspace = package;
      };
      devShells.${system}.default = pkgs.mkShell {
        inputsFrom = [ (package.override { doCheck = true; }) ];
        shellHook = ''
          # mkShell runs this after the inherited hooks. Use the physical
          # directory of an ordinary shell opened at the workspace root.
          if _vpsfree_operator_path="$(
            coreutils=${pkgs.coreutils}/bin
            workspace_root=$(pwd -P) || exit 1
            state="''${DEV_WORKSPACES_STATE-$HOME/.local/state/''${DEV_WORKSPACES_NAMESPACE-dev-workspaces}}"
            profile=$("$coreutils/realpath" -e -- "''${DEV_WORKSPACES_PROFILE-$state/profile}") || exit 1
            public=$("$coreutils/readlink" -- "$HOME/bin/dev-session") || exit 1
            [[ -d "$profile" && "$profile" == /nix/store/* ]] || exit 1
            [[ "$public" =~ ^/nix/store/[^/]+/bin/dev-session$ && -x "$public" && ! -L "$public" ]] || exit 1
            prior=$(type -P dev-session) || exit 1
            [[ $("$coreutils/realpath" -e -- "$prior") == "$public" ]] || exit 1

            key=$(printf '%s\0' "$workspace_root" "$profile" "$public" | "$coreutils/sha256sum") || exit 1
            selection="$state/operator-tools/''${key%% *}"
            [[ -L "$selection" ]] || exit 1
            tools=$("$coreutils/realpath" -e -- "$selection") || exit 1
            [[ "$tools" =~ ^/nix/store/[a-z0-9]{32}-vpsfree-cz-a-service-tools$ ]] || exit 1
            tool_path="$tools/share/dev-workspace/session-tools"
            [[ $("$coreutils/realpath" -e -- "$tool_path") == "$tool_path" ]] || exit 1
            [[ -f "$tool_path/dev-session" && -x "$tool_path/dev-session" && ! -L "$tool_path/dev-session" ]] || exit 1
            printf '%s\n' "$tool_path"
          )" 2>/dev/null; then
            export PATH="$_vpsfree_operator_path''${PATH:+:$PATH}"
          fi
          unset _vpsfree_operator_path
        '';
      };
      apps.${system}.workspace-host = {
        type = "app";
        program = "${package}/bin/workspace-host";
      };
      checks.${system} = {
        provider-fallback-composition =
          pkgs.runCommand "workspace-provider-fallback-composition-tests" { } ''
            expected=${pkgs.writeText "workspace-provider-fallback-expected.json" (builtins.toJSON providerFallbackConfig)}
            actual=${package}/share/dev-workspace/provider-fallback.json
            cmp "$expected" "$actual"
            ${pkgs.jq}/bin/jq -e '.rules == []' "$actual"
            cmp ${startingPolicy} ${package}/share/dev-workspace/daybreak-starting-preset.json
            test "$(${pkgs.coreutils}/bin/stat -c %a "$actual")" = 444
            touch "$out"
          '';
        pi-runtime-composition =
          pkgs.runCommand "workspace-pi-runtime-composition-tests"
            {
              nativeBuildInputs = [ pkgs.jq ];
            }
            ''
              expectedModels=${pkgs.writeText "workspace-pi-models-expected.json" (builtins.toJSON piModelConfig)}
              expectedProviders=${pkgs.writeText "workspace-pi-providers-expected.json" (builtins.toJSON piProviderConfig)}
              cmp "$expectedModels" ${package}/share/dev-workspace/pi-models.json
              cmp "$expectedProviders" ${package}/share/dev-workspace/pi-providers.json
              test "$(${pkgs.coreutils}/bin/stat -c %a ${package}/share/dev-workspace/pi-models.json)" = 444
              test "$(${pkgs.coreutils}/bin/stat -c %a ${package}/share/dev-workspace/pi-providers.json)" = 444
              expectedDirectModels=${pkgs.writeText "workspace-pi-direct-models-expected.json" (builtins.toJSON piDirectModelConfig)}
              expectedDirectProviders=${pkgs.writeText "workspace-pi-direct-providers-expected.json" (builtins.toJSON piDirectProviderConfig)}
              cmp "$expectedDirectModels" ${package}/share/dev-workspace/pi-direct-models.json
              cmp "$expectedDirectProviders" ${package}/share/dev-workspace/pi-direct-providers.json
              test "$(${pkgs.coreutils}/bin/stat -c %a ${package}/share/dev-workspace/pi-direct-models.json)" = 444
              test "$(${pkgs.coreutils}/bin/stat -c %a ${package}/share/dev-workspace/pi-direct-providers.json)" = 444
              ${package}/bin/workspace-portal pi-providers validate --package-root ${package}
              test -x ${package}/libexec/vpsfree-dev-workspace-migrate
              catalog=${package}/share/dev-workspace/extensions.json
              ${pkgs.jq}/bin/jq -e '
                [.commands[].name] == [
                  "kb-cleanup", "kb-contract-build", "kb-contract-fetch",
                  "kb-contract-manifest", "kb-contract-reconcile", "kb-page",
                  "kb-release", "kb-stage"
                ] and ([.skills[].name] |
                  index("update-codex") != null and index("update-nixos-release") != null)
              ' "$catalog" >/dev/null
              ${pkgs.jq}/bin/jq -r '.commands[].path' "$catalog" |
                while IFS= read -r command; do test -x "$command"; done
              test -d ${package}/share/codex/skills/update-codex
              cmp "${workspaceSource}/skills/update-nixos-release/SKILL.md" \
                "${package}/share/codex/skills/update-nixos-release/SKILL.md"
              export HOME="$TMPDIR/home"
              mkdir -m700 -p "$HOME"
              ${pkgs.coreutils}/bin/env -i HOME="$HOME" PATH=/empty TMPDIR="$TMPDIR" PI_OFFLINE=1 \
                ${piWorker.nodejs}/bin/node --input-type=module - <<'JS'
              import assert from 'node:assert/strict';
              import {mkdtempSync, readFileSync, writeFileSync} from 'node:fs';
              import {join} from 'node:path';
              import {loadSDK} from '${package}/libexec/pi-runtime/package.mjs';
              const metadata = JSON.parse(readFileSync('${package}/share/dev-workspace/pi-worker.json', 'utf8'));
              assert.equal(metadata.pi_package_root, '${piWorker.piPackage}');
              assert.equal(metadata.node_executable, '${piWorker.nodejs}/bin/node');
              const sdk = await loadSDK(metadata.pi_package_root);
              const root = mkdtempSync(join(process.env.TMPDIR, 'pi-composition-'));
              const authPath = join(root, 'auth.json');
              writeFileSync(authPath, '{}', {mode: 0o600});
              const runtime = await sdk.ModelRuntime.create({authPath,
                modelsPath: '${package}/share/dev-workspace/pi-models.json',
                modelsStorePath: join(root, 'models-store.json'), allowModelNetwork: false});
              const {getSupportedThinkingLevels} = await import('${piWorker.piPackage}/lib/pi/node_modules/@earendil-works/pi-ai/dist/index.js');
              const configured = JSON.parse(readFileSync('${package}/share/dev-workspace/pi-providers.json', 'utf8'));
              const expected = ['gpt-6-astra', 'gpt-6.1-sol', 'gpt-6.1-terra', 'gpt-6-sol', 'gpt-6-luna',
                'gpt-5.6-sol', 'gpt-5.6-terra', 'gpt-5.6-luna', 'gpt-5.5', 'gpt-6.2-sol', 'gpt-6.2-astra', 'gpt-6.3-astra'];
              assert.deepEqual(configured.catalog.models.map(model => model.id).sort(), [...expected].sort());
              for (const id of expected) {
                const model = runtime.getModel('openai', id);
                const declared = configured.catalog.models.find(model => model.id === id);
                const levels = ['low', 'medium', 'high', 'xhigh', ...(id === 'gpt-5.5' ? [] : ['max'])];
                assert.equal(model.id, id);
                assert.equal(model.api, 'openai-responses');
                assert.deepEqual(model.input, ['text', 'image']);
                assert.equal(model.baseUrl, 'http://172.16.106.12:2455/v1');
                assert.equal(model.samplingParams.parallel_tool_calls, false);
                assert.deepEqual(declared.thinking_levels, levels);
                const supported = getSupportedThinkingLevels(model);
                assert(levels.every(level => supported.includes(level)));
                assert(!supported.includes('ultra'));
                if (id === 'gpt-5.5') assert(!supported.includes('max'));
                for (const level of levels) assert.equal(model.thinkingLevelMap[level], level);
                assert(configured.catalog.routes.some(route => route.model_id === id && route.state === 'available'));
              }
              assert.equal(runtime.models.modelsStore.path, join(root, 'models-store.json'));
              assert.deepEqual(runtime.getRegisteredProviderIds(), []);
              await runtime.settleCredentialWrites();
              assert.deepEqual(JSON.parse(readFileSync(authPath, 'utf8')), {});
              // Native metadata resolution proves no real account entitlement.
              JS
              touch "$out"
            '';
        tracking-source = pkgs.runCommand "workspace-tracking-source-tests" { } ''
          test ! -e ${workspaceSource}/work
          test ! -e ${workspaceSource}/archive
          test -f ${workspaceSource}/flake.nix
          touch "$out"
        '';
        deployment-contract =
          pkgs.runCommand "dev-workspace-deployment-contract-tests"
            {
              nativeBuildInputs = [ pkgs.ruby ];
            }
            ''
              cp -R ${workspaceSource} source
              chmod -R u+w source
              patchShebangs source/bin
              ruby source/test/deployment_contract_test.rb
              touch "$out"
            '';
        storage-retention =
          pkgs.runCommand "workspace-storage-retention-tests"
            {
              nativeBuildInputs = [
                pkgs.ruby
                pkgs.git
              ];
              DEV_WORKSPACE_RUNTIME_SOURCE = vpsfree-dev-workspace.inputs.dev-workspace;
            }
            ''
              ruby ${workspaceSource}/test/storage_retention_test.rb
              touch "$out"
            '';
        agent-instructions =
          pkgs.runCommand "workspace-agent-instructions-tests"
            {
              nativeBuildInputs = [ pkgs.ruby ];
            }
            ''
              ruby ${workspaceSource}/test/agent_instructions_test.rb
              touch "$out"
            '';
        agent-team-policy =
          pkgs.runCommand "workspace-agent-team-policy-tests"
            {
              nativeBuildInputs = [ pkgs.jq ];
            }
            ''
              catalog=${package}/share/dev-workspace/agent-teams.json
              metadata=${package}/share/dev-workspace/package.json
              test -f "$catalog"
              ${pkgs.jq}/bin/jq -e '
                . as $catalog |
                [{id: "delegated", count: 2}, {id: "delegated_3", count: 3},
                 {id: "delegated_4", count: 4}, {id: "delegated_5", count: 5},
                 {id: "delegated_6", count: 6}] as $variants |
                .schema_version == 6 and
                .execution_access == "full_access" and
                ([.teams[].roles[].instructions] | all(utf8bytelength > 0 and utf8bytelength <= 4096)) and
                .default_team == "delegated" and
                .default_development_team == "delegated" and
                (.teams | keys) == ["delegated", "delegated_3", "delegated_4", "delegated_5", "delegated_6", "lead_designed", "lead_reviewed", "solo"] and
                .capacity.required_native_child_threads == 9 and
                .capacity.required_native_child_threads == ([.teams[].max_open_agents] | max) and
                (all($variants[]; . as $variant | $catalog.teams[$variant.id] |
                  .initial_member_counts == {implementer: $variant.count} and
                  .max_open_agents == ($variant.count + 3) and
                  .design_owner == "designer" and
                  .roles == $catalog.teams.delegated.roles and
                  .routing == $catalog.teams.delegated.routing and
                  .lifecycle == $catalog.teams.delegated.lifecycle and
                  .mode == "development" and .service_policy == "non_priority"
                )) and
                (.teams[.default_development_team].roles | to_entries |
                  map(select(.value.purpose == "review")) | sort_by(.key) | .[0].value) == .teams.delegated.roles.reviewer and
                .work_policy.design.default == "xhigh" and
                .work_policy.design.simple == "high" and
                .work_policy.design.allowed == ["high", "xhigh"] and
                .work_policy.design.simple_requires_reason == true and
                .work_policy.design.followup == "retain" and
                .work_policy.implementation.default == "xhigh" and
                .work_policy.implementation.simple == "high" and
                .work_policy.implementation.allowed == ["high", "xhigh"] and
                .work_policy.implementation.simple_requires_reason == true and
                .work_policy.implementation.followup == "retain" and
                .teams.solo.max_open_agents == 0 and
                .teams.solo.design_owner == "team_lead" and
                (.teams.solo.roles | keys) == ["team_lead"] and
                .teams.solo.roles.team_lead.access == "workspace_write" and
                .teams.solo.roles.team_lead.effort == "high" and
                .teams.solo.roles.team_lead.allowed_efforts == ["high", "xhigh"] and
                .teams.solo.roles.team_lead.model == "${presets.standard.sol}" and
                .teams.solo.roles.team_lead.purpose == "lead" and
                (.teams.solo.roles.team_lead.instructions | contains("Investigate, design and edit application code yourself without automatic specialists")) and
                (.teams.solo.roles.team_lead.instructions | contains("End each turn with a compact checklist")) and
                .teams.delegated.max_open_agents == 5 and
                .teams.delegated.initial_member_counts.implementer == 2 and
                .teams.delegated.design_owner == "designer" and
                (.teams.delegated.roles | keys | sort) == (["designer", "implementer", "observer", "reviewer", "team_lead"] | sort) and
                .teams.delegated.roles.team_lead.access == "workspace_write" and
                .teams.delegated.roles.team_lead.allowed_efforts == ["high", "xhigh"] and
                .teams.delegated.roles.team_lead.model == "${presets.standard.sol}" and
                .teams.delegated.roles.team_lead.effort == "high" and
                (.teams.delegated.roles.team_lead.instructions | contains("End each turn with a compact checklist")) and
                (.teams.delegated.roles.team_lead.instructions | contains("Use available implementers for independent work")) and
                (.teams.delegated.roles.team_lead.instructions | contains("do not take over delegated application edits")) and
                (.teams.delegated.roles.team_lead.instructions | contains("full base-to-head series")) and
                .teams.delegated.roles.designer.model == "${presets.standard.astra}" and
                .teams.delegated.roles.designer.purpose == "design" and
                .teams.delegated.roles.designer.access == "workspace_write" and
                .teams.delegated.roles.designer.effort == "xhigh" and
                .teams.delegated.roles.designer.allowed_efforts == ["high", "xhigh"] and
                .teams.delegated.roles.designer.lifetime == "session" and
                (.teams.delegated.roles.designer.instructions | contains("work/<slug>/design.md")) and
                (.teams.delegated.roles.designer.instructions | contains("application implementation belongs to implementers")) and
                .teams.delegated.roles.implementer.model == "${presets.standard.sol}" and
                .teams.delegated.roles.implementer.access == "workspace_write" and
                .teams.delegated.roles.implementer.effort == "xhigh" and
                .teams.delegated.roles.implementer.allowed_efforts == ["high", "xhigh"] and
                .teams.delegated.roles.implementer.lifetime == "session" and
                (.teams.delegated.roles.implementer.instructions | contains("Refer consequential design deviations through the lead")) and
                .teams.delegated.roles.reviewer.model == "${presets.standard.sol}" and
                .teams.delegated.roles.reviewer.access == "read_only" and
                .teams.delegated.roles.reviewer.effort == "xhigh" and
                .teams.delegated.roles.reviewer.allowed_efforts == ["xhigh"] and
                .teams.delegated.roles.reviewer.lifetime == "session" and
                .teams.delegated.roles.reviewer.fresh_context == true and
                (.teams.delegated.roles.reviewer.instructions | contains("complete base-to-head history")) and
                (.teams.delegated.roles.reviewer.instructions | contains("Earlier review is allowed only on an explicit user request")) and
                (.teams.delegated.roles.reviewer.instructions | contains("after all intended changes are committed and quick checks pass")) and
                .teams.lead_designed.roles.team_lead.model == "${presets.standard.sol}" and
                .teams.lead_designed.roles.team_lead.effort == "xhigh" and
                .teams.lead_designed.design_owner == "team_lead" and
                .teams.lead_designed.max_open_agents == 3 and
                (.teams.lead_designed.roles | keys | sort) == (["implementer", "observer", "reviewer", "team_lead"] | sort) and
                .teams.lead_designed.roles.team_lead.access == "workspace_write" and
                .teams.lead_designed.roles.team_lead.allowed_efforts == ["high", "xhigh"] and
                (.teams.lead_designed.roles.team_lead.instructions | contains("Own substantive technical design and write work/<slug>/design.md")) and
                .teams.lead_designed.roles.implementer.model == "${presets.standard.sol}" and
                .teams.lead_designed.roles.reviewer.model == "${presets.standard.sol}" and
                .teams.lead_reviewed.mode == "development" and
                .teams.lead_reviewed.design_owner == "team_lead" and
                .teams.lead_reviewed.max_open_agents == 2 and
                (.teams.lead_reviewed.roles | keys) == ["observer", "reviewer", "team_lead"] and
                .teams.lead_reviewed.roles.team_lead.model == "${presets.standard.sol}" and
                .teams.lead_reviewed.roles.team_lead.effort == "xhigh" and
                .teams.lead_reviewed.roles.team_lead.allowed_efforts == ["high", "xhigh"] and
                .teams.lead_reviewed.roles.team_lead.access == "workspace_write" and
                (.teams.lead_reviewed.roles.team_lead.instructions | contains("Investigate, design and edit application code yourself")) and
                (.teams.lead_reviewed.roles.team_lead.instructions | contains("ready retained review-purpose member")) and
                .teams.lead_reviewed.roles.reviewer.model == "${presets.standard.astra}" and
                .teams.lead_reviewed.roles.reviewer.effort == "xhigh" and
                .teams.lead_reviewed.roles.reviewer.allowed_efforts == ["xhigh"] and
                .teams.lead_reviewed.roles.reviewer.access == "read_only" and
                .teams.lead_reviewed.roles.reviewer.purpose == "review" and
                .teams.lead_reviewed.roles.reviewer.fresh_context == true and
                .teams.lead_reviewed.roles.reviewer.lifetime == "session" and
                ([.teams[].roles.team_lead.instructions] | unique | length) == 4 and
                ([.teams[].roles.team_lead.instructions] | all(
                  contains("all intended changes are committed, and quick checks pass, before long integration tests") and
                  contains("Completed substantive documentation and configuration deliverables are included") and
                  contains("Routine planning, investigation, findings, session tracking and evidence alone never trigger automatic review") and
                  contains("Earlier review requires an explicit user request, is advisory, and does not replace final review") and
                  contains("Adding, replacing or reconfiguring team members requires explicit user direction")
                )) and
                ([.teams[] | select(.roles.implementer)] | all(
                  .roles.implementer.instructions | contains("architect-owned or lead-owned design and verification brief for substantive work")
                )) and
                .teams.delegated.roles.observer.purpose == "general" and
                .teams.delegated.roles.observer.access == "read_only" and
                .teams.delegated.roles.observer.model == "${presets.standard.sol}" and
                .teams.delegated.roles.observer.effort == "xhigh" and
                .teams.lead_reviewed.roles.observer == .teams.delegated.roles.observer and
                .teams.lead_designed.roles.observer == .teams.delegated.roles.observer and
                .utilities.verification_watcher.model == "gpt-6-luna" and
                .utilities.verification_watcher.effort == "low" and
                .utilities.verification_watcher.behavior == "verification_watcher" and
                .utilities.verification_watcher.lifetime == "operation" and
                .utilities.verification_watcher.max_concurrent == 1 and
                .utilities.verification_watcher.required_for == [
                  "long_check", "uncertain_check", "workflow_wait", "ci_wait", "deployment_wait"
                ] and
                ([.teams[].roles | keys[]] | index("verification_watcher") | not) and
                ([.teams[].roles[].model] | all(. == "${presets.standard.sol}" or . == "${presets.standard.astra}")) and
                ([.. | strings] | all(contains("gpt-5.6-") | not))
              ' "$catalog" >/dev/null
              ${pkgs.jq}/bin/jq -e '
                .agent_teams.managed == true and
                .agent_teams.catalog.schema_version == 6 and
                .agent_teams.native_capacity.config_key == "agents.max_concurrent_threads_per_session" and
                .agent_teams.native_capacity.required_value == 9
              ' "$metadata" >/dev/null
              ${pkgs.jq}/bin/jq -r '.agent_teams.native_role_configs[].path' "$metadata" |
                while IFS= read -r path; do
                  config=${package}/$path
                  test -f "$config"
                  grep -Fx 'sandbox_mode = "danger-full-access"' "$config"
                  grep -Fx 'approval_policy = "never"' "$config"
                  if grep -Eq "^(model|model_reasoning_effort) =" "$config"; then
                    echo "native role configuration overrides runtime settings" >&2
                    exit 1
                  fi
                done
              touch "$out"
            '';
        cluster-provider-composition =
          pkgs.runCommand "workspace-cluster-provider-composition-tests"
            {
              nativeBuildInputs = [ pkgs.jq ];
            }
            ''
              workspace=${workspaceSource}/.dev-workspace.json
              catalog=${package}/share/dev-workspace/extensions.json
              expected=$(${pkgs.jq}/bin/jq -c \
                '.developmentClusterProviders | sort' "$workspace")
              actual=$(${pkgs.jq}/bin/jq -c \
                '[.clusterProviders[].id] | sort' "$catalog")
              test "$expected" = "$actual"
              for provider in $(${pkgs.jq}/bin/jq -r \
                '.developmentClusterProviders[]' "$workspace"); do
                command=$(${pkgs.jq}/bin/jq -er \
                  --arg provider "$provider" \
                  '.clusterProviders[] | select(.id == $provider) | .command' \
                  "$catalog")
                test -x "$command"
                test -x ${package}/libexec/workspace-portal/"$provider"-devcluster
              done
              touch "$out"
            '';
      };
    };
}
