# Selected source and build references

Core source is published at
https://github.com/vpsfreecz/confctl/tree/9a66641eb45e5b518232b5b6c8eca1b67311eeb3.
Its existing executable recipes are
[nix/package.nix](https://github.com/vpsfreecz/confctl/blob/9a66641eb45e5b518232b5b6c8eca1b67311eeb3/nix/package.nix),
[experiments/confctl-go/package.nix](https://github.com/vpsfreecz/confctl/blob/9a66641eb45e5b518232b5b6c8eca1b67311eeb3/experiments/confctl-go/package.nix) and
[nix/docgen-tool.nix](https://github.com/vpsfreecz/confctl/blob/9a66641eb45e5b518232b5b6c8eca1b67311eeb3/nix/docgen-tool.nix).
The exact dependency/toolchain selection is recorded by the committed flake.lock,
go.mod/go.sum and nix/go-dependency-hashes.nix at that revision.

The public Go SDK identity is
`github.com/vpsfreecz/confctl@v1.0.1-0.20261016133431-9a66641eb45e`:

- Sum:`h1:FEiRpH+65DBkV/nhNRF3i7iPgmT497/4oMzzYPJhqWE=`.
- GoModSum:`h1:DGque96qb5keMGVRgjr5NeSN6qQ9WbpQUArOhAd4ilk=`.
- Origin:`9a66641eb45e5b518232b5b6c8eca1b67311eeb3`.

Public download/source readback is in final-public-sdk-binding.json. The exact
ordinary/proxy dependency bytes and modes are in final-dependency-content-binding.json.

Configuration source selected for review is
`394c63ed4cb04b1f70e14708c0443bf92440c256`, over default
`ae98e9dbf05cd3f6b2d0c32255a4cb2d58c3865b`. Its recipe is
`extensions/default.nix` and its caller/toolchain is selected by flake.nix and
flake.lock at that commit. It uses Nixpkgs26f4107e/Go1.26.8 and the existing
Ruby3.4 overlay. Feature publication/readback completed after independent review and actual
acceptance. Exact published source and recipe:
https://github.com/vpsfreecz/vpsfree-cz-configuration/tree/394c63ed4cb04b1f70e14708c0443bf92440c256
and
https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/394c63ed4cb04b1f70e14708c0443bf92440c256/extensions/default.nix.
No default integration is selected.

The existing site MIT text is1061 bytes, SHA256
e4ae7a0e6715b967091824763d6ba546198a5f09966531c8bf43a03b9307f199.
The compiled SDK/core GPL-3.0-only text is35149 bytes, SHA256
3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986.
The finite packaging checks verify copied texts and their owning artifacts;
they do not establish every whole-work or corresponding-source distribution
obligation or grant an SDK exception. Retain these source and recipe identities
with the final installed acceptance and handoff.
