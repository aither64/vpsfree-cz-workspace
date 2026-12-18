# PXE evaluation repair

The pxe tag selects 14 images per carrier, including production, staging and
nixos-live. The server hosts use pxe-server. At 8a9f7ec4 production requests
nixos-26.11 but the lock records nixos-26.05 as the original ref. Nix
resolves c11a2397 instead of the selected 66c57d83. Keep the existing
production revision and hash, matching staging. Regenerate through confctl
using the release procedure then set the exact desired pin. The user requires independent Nixpkgs refreshes. Remove the global perf
override. Apply the maps patch to perf in the immutable kernel package
set, with the original linuxPackages implementation on the historical
build without a top-level perf. Install that package once per OS node and
keep the NixOS package unchanged. Test runtime derivation equality with both
66c57d83 and c11a2397, plus the old kernel case and stock NixOS perf.
The separate production and staging channels retain their normal independent
release controls and matching locks.

The fatal warning trace points to the immutable kernel builder in
os/packages/linux/generic.nix. Supply its legacy isLinux field using the
pinned stdenv.hostPlatform.isLinux and is64bit at the callPackage boundary in
os/packages/linux/packages.nix. Keep the pinned scope, build selection,
recipe blobs, config and kernel derivations identical. Compare derivations
before and after and use abort-on-warn. No kernel update, API, persistent
data, migration, runtime, or rollout change. Publish the OS branch, then
pin the same OS revision on the configuration channels using that provider.
Return to the previous OS pin if necessary while retaining the lock fix.

Verify the selector and affected runtime derivations with eval-cache off.
The local environment lacks deployment keys. Use isolated inert fixtures
for evaluation only and keep them out of source, deployment and real
generations. Check hook results and branch history, then independent review
before longer builds. Integrate OS staging then configuration master after verification. No activation.
