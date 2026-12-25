{
  servingSource,
  reconnectSource ? null,
  reconnectHistoryReaderSource ? null,
  freshSource ? null,
  freshHistoryReaderSource ? null,
  freshWriterSource ? null,
  viewerSource ? null,
  viewerHistoryReaderSource ? null,
  successorSource ? null,
  successorWriterSource ? null,
  successorViewerSource ? null,
  successorViewerHistoryReaderSource ? null,
  newPrimarySource ? null,
  newPrimaryWriterSource ? null,
  newPrimaryHistoryReaderSource ? null,
  newPrimaryViewerHistoryReaderSource ? null,
  newPrimaryReadSteps ? false,
  newPrimarySessionTiming ? false,
  rebasedOwnSource ? null,
  rebasedWriterSource ? null,
  rebasedOwnReaderSource ? null,
  rebasedViewerReaderSource ? null,
  ordinaryNew ? null,
  ordinarySuccessor ? null,
  lastingRecovery ? null,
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
  viewerRevision = "f42acdb64dac1278d8ba1cc8f653fdb602895a52";
  viewerReaderRevision = "78c111e8bb37f412a6ae7506d280442535c55ac0";
  successorRevision = "6d765bf56ce8884620240937663076ebc2224cb9";
  successorWriterRevision = "971f0d543f2f57be5fece21a7ee12e5d96af6906";
  successorViewerRevision = "31979611ebaad7b5290f5f49bf4969124e9508ea";
  successorViewerReaderRevision = "772dc353cb2302694d826c2cd382071cebc0e3d0";
  newPrimaryRevision = "78963c9e223031871d260a2ff79c713764a3974b";
  newPrimaryWriterRevision = "a3b672cd62b73af1f699eda0de2512473da174ed";
  newPrimaryReaderRevision = "0cca80ce3670c2f8e26af0cedc19803fb18e8b6e";
  newPrimaryViewerReaderRevision = "4dff61b1f024810e52199f642c9423afde116e45";
  rebasedOwnRevision = "0833737cd5702a492a2ae5a56e0fe24d1e0ed318";
  rebasedWriterRevision = "37f4aa8e64a0edfd12699b4f91c4ceda49e6be26";
  rebasedOwnReaderRevision = "7a03f41c7fb1129846c28603ab0490b9dbc352e7";
  rebasedViewerReaderRevision = "6b462bdd4cefe0b86967c838567cc26349e9d824";
  useNewPrimary = newPrimarySource != null;
  useRebased = rebasedWriterSource != null;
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
  makeServing = { app, writer, writerRev, reader, readerRev, readerNativePlain ? false, readerReadSteps ? false, readerSessionTiming ? false, readerEarlier ? false, primaryHistoryReader ? null, savedNHistoryReader ? null, savedRHistoryReader ? null, aServiceWriter ? null, pairedPackage ? null, primaryPackage ? null, previousPrimaryPackage ? null, ordinaryPredecessors ? [], useOwnWriter ? false, recovery ? null }:
    let
      mapped = (app.lib.daybreakStartingPolicySchema or 2) == 3;
      package = app.lib.mkPackageWithSnajpagent writer ({
      inherit pkgs teamConfig;
      portalServing = {
        inherit runtimePackage workspaceName workspaceRoot;
        historyReader = {
          package = reader;
          revision = readerRev;
        } // pkgs.lib.optionalAttrs readerNativePlain { nativePlain = true; }
          // pkgs.lib.optionalAttrs readerReadSteps { readSteps = true; }
          // pkgs.lib.optionalAttrs readerSessionTiming { sessionTiming = true; }
          // pkgs.lib.optionalAttrs readerEarlier { earlier = true; };
        freshManagedNew = true;
      } // pkgs.lib.optionalAttrs (primaryHistoryReader != null) { inherit primaryHistoryReader; }
        // pkgs.lib.optionalAttrs (savedNHistoryReader != null) { inherit savedNHistoryReader; }
        // pkgs.lib.optionalAttrs (savedRHistoryReader != null) { inherit savedRHistoryReader; }
        // pkgs.lib.optionalAttrs (aServiceWriter != null) { inherit aServiceWriter; }
        // pkgs.lib.optionalAttrs (pairedPackage != null) { inherit pairedPackage; }
        // pkgs.lib.optionalAttrs (primaryPackage != null) { inherit primaryPackage; }
        // pkgs.lib.optionalAttrs (previousPrimaryPackage != null) { inherit previousPrimaryPackage; }
        // pkgs.lib.optionalAttrs (ordinaryPredecessors != []) { inherit ordinaryPredecessors; }
        // pkgs.lib.optionalAttrs (recovery != null) { inherit (recovery) recoveryPackage updateHost; }
        // pkgs.lib.optionalAttrs useOwnWriter { useOwnWriter = true; };
      snajpagentTerminalAttachRevision = writerRev;
      snajpagentCodexEnrollmentRevision = writerRev;
      snajpagentManagedNewRevision = writerRev;
      snajpagentGatewayTurnsRevision = writerRev;
      snajpagentManagedSessionRevision = writerRev;
      snajpagentNativeTeamRevision = writerRev;
      snajpagentNativeTeamGoalsRevision = writerRev;
      snajpagentNativeDirectRevision = writerRev;
    } // pkgs.lib.optionalAttrs mapped {
      providerFallbackConfig = import ./provider-fallback.nix;
    });
    in if useOwnWriter && mapped then withDaybreakBluePolicy app true package else package;
  withDaybreakBluePolicy = app: offerCodex: package:
    let
      # Retained viewers need their original schema and exact output path.
      policy = pkgs.writeText "daybreak-starting-preset.json" (
        if (app.lib.daybreakStartingPolicySchema or 2) == 3 then
          (import ./model-presets.nix).policy offerCodex
        else
          ''{"schema":2,"model":"gpt-6-sol","codexPolicy":"blue-v2","offerCodex":${if offerCodex then "true" else "false"}}'' + "\n"
      );
    in package.overrideAttrs (previous: {
      postInstall = previous.postInstall + ''
        install -Dm444 ${policy} "$out/share/dev-workspace/daybreak-starting-preset.json"
      '';
    });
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
assert pkgs.lib.assertMsg (successorSource == null || viewerSource != null)
  "The successor requires the existing viewer and its passive reader.";
assert pkgs.lib.assertMsg (
  if useRebased then
    useNewPrimary && successorViewerSource != null
    && exactRevision rebasedOwnSource rebasedOwnRevision
    && exactRevision rebasedWriterSource rebasedWriterRevision
    && exactRevision rebasedOwnReaderSource rebasedOwnReaderRevision
    && exactRevision rebasedViewerReaderSource rebasedViewerReaderRevision
  else rebasedOwnSource == null && rebasedOwnReaderSource == null && rebasedViewerReaderSource == null
) "The rebased New selection requires the exact R app, writer and two readers above retained N.";
assert pkgs.lib.assertMsg (successorViewerSource == null || successorSource != null)
  "The successor viewer requires the existing successor writer package.";
assert pkgs.lib.assertMsg (ordinaryNew == null || useRebased)
  "Ordinary New requires retained R above N, H and D.";
assert pkgs.lib.assertMsg (ordinarySuccessor == null || (ordinaryNew != null && lastingRecovery == null))
  "The ordinary successor requires the existing S owner without a recovery selection.";
assert pkgs.lib.assertMsg (lastingRecovery == null || ordinaryNew != null)
  "Lasting recovery requires the ordinary S owner above retained R.";
assert pkgs.lib.assertMsg (builtins.all (source: (source != null) == useNewPrimary)
  [ newPrimaryWriterSource newPrimaryHistoryReaderSource newPrimaryViewerHistoryReaderSource ]
  && (!useNewPrimary || successorViewerSource != null))
  "The new primary requires the original N application, writer and reader and its dedicated viewer reader.";
assert pkgs.lib.assertMsg (builtins.isBool newPrimaryReadSteps && builtins.isBool newPrimarySessionTiming
  && (!(newPrimaryReadSteps || newPrimarySessionTiming) || useNewPrimary))
  "The N viewer reader capabilities require the exact new primary graph.";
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
  // pkgs.lib.optionalAttrs (successorSource != null) (
    let
      successor = loadServing successorSource successorWriterSource;
      successorWriterPackage = successor.packages.${system}.snajpagent;
      successorPackage = makeServing {
        app = successor;
        writer = successorWriterPackage;
        writerRev = successorWriterRevision;
        reader = viewerReaderPackage;
        readerRev = viewerReaderRevision;
        pairedPackage = servingPackage;
        previousPrimaryPackage = freshPackage;
        useOwnWriter = true;
      };
    in
    assert pkgs.lib.assertMsg (exactRevision successorSource successorRevision)
      "The successor portal must match the pinned serving source revision.";
    assert pkgs.lib.assertMsg (exactRevision successorWriterSource successorWriterRevision)
      "The successor writer must match the exact qualified native revision.";
    { inherit successorPackage successorWriterPackage; }
    // pkgs.lib.optionalAttrs (successorViewerSource != null) (
      let
        successorViewerReaderPackage = makeReader freshSource successorViewerHistoryReaderSource;
        newPrimaryApp = loadServing newPrimarySource newPrimaryWriterSource;
        newPrimaryWriterPackage = newPrimaryApp.packages.${system}.snajpagent;
        newPrimaryReaderPackage = makeReader newPrimarySource newPrimaryHistoryReaderSource;
        newPrimaryViewerReaderPackage = makeReader
          (if useRebased then rebasedOwnSource else successorViewerSource)
          newPrimaryViewerHistoryReaderSource;
        newPrimaryHistoryReader = {
          package = newPrimaryViewerReaderPackage;
          revision = newPrimaryViewerReaderRevision;
        } // pkgs.lib.optionalAttrs newPrimaryReadSteps { readSteps = true; }
          // pkgs.lib.optionalAttrs newPrimarySessionTiming { sessionTiming = true; };
        newPrimaryPackage = makeServing {
          app = newPrimaryApp;
          writer = newPrimaryWriterPackage;
          writerRev = newPrimaryWriterRevision;
          reader = newPrimaryReaderPackage;
          readerRev = newPrimaryReaderRevision;
          pairedPackage = servingPackage;
          previousPrimaryPackage = successorPackage;
          useOwnWriter = true;
        };
        rebasedApp = loadServing rebasedOwnSource rebasedWriterSource;
        rebasedWriterPackage = rebasedApp.packages.${system}.snajpagent;
        rebasedOwnReaderPackage = makeReader rebasedOwnSource rebasedOwnReaderSource;
        rebasedViewerReaderPackage = makeReader rebasedOwnSource rebasedViewerReaderSource;
        rebasedOwnPackage = makeServing {
          app = rebasedApp;
          writer = rebasedWriterPackage;
          writerRev = rebasedWriterRevision;
          reader = rebasedOwnReaderPackage;
          readerRev = rebasedOwnReaderRevision;
          pairedPackage = servingPackage;
          previousPrimaryPackage = newPrimaryPackage;
          useOwnWriter = true;
        };
        rebasedHistoryReader = {
          package = rebasedViewerReaderPackage;
          revision = rebasedViewerReaderRevision;
          readSteps = true;
          sessionTiming = true;
        };
        selected = if useRebased then {
          app = loadServing successorViewerSource rebasedWriterSource;
          writer = rebasedWriterPackage;
          writerRev = rebasedWriterRevision;
          primary = rebasedOwnPackage;
        } else if useNewPrimary then {
          app = loadServing successorViewerSource newPrimaryWriterSource;
          writer = newPrimaryWriterPackage;
          writerRev = newPrimaryWriterRevision;
          primary = newPrimaryPackage;
        } else {
          app = loadServing successorViewerSource successorWriterSource;
          writer = successorWriterPackage;
          writerRev = successorWriterRevision;
          primary = successorPackage;
        };
      in
      assert pkgs.lib.assertMsg (exactRevision successorViewerSource successorViewerRevision)
        "The successor viewer must match the pinned serving source revision.";
      assert pkgs.lib.assertMsg (exactRevision successorViewerHistoryReaderSource successorViewerReaderRevision)
        "The successor viewer requires the exact qualified passive Room reader.";
      assert pkgs.lib.assertMsg (!useNewPrimary || (
        exactRevision newPrimarySource newPrimaryRevision
        && exactRevision newPrimaryWriterSource newPrimaryWriterRevision
        && exactRevision newPrimaryHistoryReaderSource newPrimaryReaderRevision
        && exactRevision newPrimaryViewerHistoryReaderSource newPrimaryViewerReaderRevision))
        "The new primary and both N readers must match the exact qualified revisions.";
      {
        inherit successorViewerReaderPackage;
        successorViewerPackage = withDaybreakBluePolicy selected.app false (makeServing {
          inherit (selected) app writer writerRev;
          primaryHistoryReader =
            if useRebased then rebasedHistoryReader else if useNewPrimary then newPrimaryHistoryReader else null;
          savedNHistoryReader = if useRebased then newPrimaryHistoryReader else null;
          reader = successorViewerReaderPackage;
          readerRev = successorViewerReaderRevision;
          readerNativePlain = true;
          readerReadSteps = true;
          readerSessionTiming = true;
          readerEarlier = true;
          pairedPackage = servingPackage;
          primaryPackage = selected.primary;
        });
      } // pkgs.lib.optionalAttrs useNewPrimary {
        inherit newPrimaryPackage newPrimaryWriterPackage newPrimaryReaderPackage newPrimaryViewerReaderPackage;
      } // pkgs.lib.optionalAttrs useRebased {
        inherit rebasedOwnPackage rebasedWriterPackage rebasedOwnReaderPackage rebasedViewerReaderPackage;
      } // pkgs.lib.optionalAttrs (ordinaryNew != null) (
        let
          writerRev = "2b541f31408ffcd06172319db70eaf649a8edaf1";
          ownReaderRev = "a17947484e2e88c959052ae3b2dc05c2a26ab9da";
          viewerReaderRev = "ad9f7708577e7394db2a16f4f55287a0d11aa9de";
          inherit (ordinaryNew) appSource appRevision writerSource ownReaderSource viewerReaderSource aServiceWriter;
          app = loadServing appSource writerSource;
          writer = app.packages.${system}.snajpagent;
          ordinaryOwnReader = makeReader appSource ownReaderSource;
          ordinaryNewOwnPackage = makeServing {
            inherit app writer writerRev aServiceWriter;
            reader = ordinaryOwnReader;
            readerRev = ownReaderRev;
            pairedPackage = servingPackage;
            previousPrimaryPackage = rebasedOwnPackage;
            useOwnWriter = true;
          };
          ordinaryViewerArgs = {
            inherit app writer writerRev;
            reader = successorViewerReaderPackage;
            readerRev = successorViewerReaderRevision;
            readerNativePlain = true;
            readerReadSteps = true;
            readerSessionTiming = true;
            readerEarlier = true;
            primaryHistoryReader = {
              package = makeReader appSource viewerReaderSource;
              revision = viewerReaderRev;
              readSteps = true;
              sessionTiming = true;
            };
            savedRHistoryReader = rebasedHistoryReader;
            savedNHistoryReader = newPrimaryHistoryReader;
            pairedPackage = servingPackage;
            primaryPackage = ordinaryNewOwnPackage;
          };
        in
        assert pkgs.lib.assertMsg (
          builtins.attrNames ordinaryNew == [ "aServiceWriter" "appRevision" "appSource" "ownReaderSource" "viewerReaderSource" "writerSource" ]
          && exactRevision appSource appRevision && appRevision != successorViewerRevision
          && appSource.inputs.codex-web.outPath == successorViewerSource.inputs.codex-web.outPath
          && exactRevision writerSource writerRev
          && exactRevision ownReaderSource ownReaderRev
          && exactRevision viewerReaderSource viewerReaderRev
          && pkgs.lib.isDerivation aServiceWriter
        ) "Ordinary New requires the exact app, SDK, writer, readers and guarded service companion.";
        {
          inherit ordinaryNewOwnPackage;
          ordinaryNewViewerPackage = withDaybreakBluePolicy app true (makeServing ordinaryViewerArgs);
        } // pkgs.lib.optionalAttrs (ordinarySuccessor != null) (
          let
            inherit (ordinarySuccessor) source revision writerSource savedOwnerRoot;
            nextWriterRevision = "4007e3928ebc4a248815b7f3af4d13d73a1cceb0";
            nextApp = loadServing source writerSource;
            nextWriter = nextApp.packages.${system}.snajpagent;
            ordinarySuccessorOwnPackage = makeServing {
              inherit aServiceWriter;
              app = nextApp;
              writer = nextWriter;
              writerRev = nextWriterRevision;
              reader = ordinaryOwnReader;
              readerRev = ownReaderRev;
              pairedPackage = servingPackage;
              previousPrimaryPackage = ordinaryNewOwnPackage;
              ordinaryPredecessors = [{
                package = ordinaryNewOwnPackage;
                writerRevision = writerRev;
              }];
              useOwnWriter = true;
            };
          in
          assert pkgs.lib.assertMsg (
            builtins.attrNames ordinarySuccessor == [ "revision" "savedOwnerRoot" "source" "writerSource" ]
            && appRevision == "75af1a5b042b5cd52d2ea6aefd9ac1f187deac76"
            && savedOwnerRoot == ordinaryNewOwnPackage.outPath
            && exactRevision source revision && revision != appRevision
            && source.inputs.codex-web.outPath == appSource.inputs.codex-web.outPath
            && exactRevision writerSource nextWriterRevision
          ) "The ordinary successor requires the exact same-lane S owner, SDK, app and selected native source.";
          {
            inherit ordinarySuccessorOwnPackage;
            ordinarySuccessorViewerPackage = withDaybreakBluePolicy nextApp true (makeServing (ordinaryViewerArgs // {
              app = nextApp;
              writer = nextWriter;
              writerRev = nextWriterRevision;
              primaryPackage = ordinarySuccessorOwnPackage;
            }));
          }
        ) // pkgs.lib.optionalAttrs (lastingRecovery != null) (
          let
            inherit (lastingRecovery) host proof helperSource;
            lastingSource = lastingRecovery.appSource;
            lastingWriterSource = lastingRecovery.writerSource;
            targetApp = loadServing lastingSource lastingWriterSource;
            targetWriter = targetApp.packages.${system}.snajpagent;
            sources = [ successorPackage freshPackage ];
            lastingRecoveryOwnerPackage = targetApp.lib.mkPackageWithSnajpagent targetWriter {
              inherit pkgs teamConfig;
              snajpagentManagedSessionRevision = lastingWriterSource.rev;
              snajpagentNativeTeamRevision = lastingWriterSource.rev;
              snajpagentRoomRecovery = proof // { sourcePackages = sources; };
              snajpagentRecoveryPriorB = servingPackage;
              snajpagentRecoveryCompanion = aServiceWriter;
            };
            lastingRecoveryUpdateHost = pkgs.callPackage (helperSource + "/nix/snajpagent-update-host-package.nix") {
              inherit (host) ownerUid stateRoot incumbentHelper;
              workspace = toString workspaceRoot;
              target = lastingRecoveryOwnerPackage;
              inherit sources;
            };
          in
          assert pkgs.lib.assertMsg (
            builtins.attrNames lastingRecovery == [ "appRevision" "appSource" "helperSource" "host" "proof" "writerSource" ]
            && exactRevision lastingSource lastingRecovery.appRevision
            && lastingRecovery.appRevision != appRevision
            && lastingSource.inputs.codex-web.outPath == appSource.inputs.codex-web.outPath
            && exactRevision lastingWriterSource "8e8ef2fae56a90ac33ac387b2c4603079dd4a09b"
            && builtins.attrNames proof == [ "decoderSHA256" "ownReader" "passiveReader" "writer" "writerSHA256" ]
            && proof.writer.drvPath == targetWriter.drvPath
            && proof.writer.outPath == targetWriter.outPath
            && proof.ownReader.package.sourceRevision == ownReaderRev
            && proof.passiveReader.package.sourceRevision == "b96ad210236d75b5c06dc92677c16fb04b9c61fe"
            && host.workspaceName == workspaceName
            && host.workspaceRoot == toString workspaceRoot
            && host.sourceApp == successorPackage.outPath
          ) "Lasting recovery requires the same lane's H/D sources and the measured writer and reader roles.";
          {
            inherit lastingRecoveryOwnerPackage lastingRecoveryUpdateHost;
            lastingRecoveryViewerPackage = withDaybreakBluePolicy targetApp true (makeServing (ordinaryViewerArgs // {
              app = loadServing lastingSource writerSource;
              recovery = {
                recoveryPackage = lastingRecoveryOwnerPackage;
                updateHost = lastingRecoveryUpdateHost;
              };
            }));
          }
        )
      )
    )
  )
)
