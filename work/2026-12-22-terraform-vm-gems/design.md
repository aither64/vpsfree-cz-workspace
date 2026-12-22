# Ruby source gems in the provider VM

The provider's services VM builds vpsAdmin from the provider flake lock.
Nix bundlerEnv fetches the source gem. Bundix selected a native Nokogiri
variant when the Ruby platform was missing, so its digest and dependencies
describe the wrong artifact. Include the Ruby platform during package
resolution and check generic Nokogiri, mini_portile2 and Prism. Avoid a
handwritten hash, forced dependency downgrade, test override or changes
to application Gemfiles. Limit resolution churn and validate regeneration.
Keep CI selection explicit for a changed packaging task. No public or
persisted contract changes. The upstream commit and its downstream
consumer pin are the two integration units.

Quick checks cover generated files and version differences, real source
hashes, Nix formatting, hooks, selection and any touched logic. Review
before VM tests. Verify the provider's lock changed only as intended.
Pass the unmodified workflows test on the real published upstream revision
and inspect CI. Release temporary outputs after all consumers finish.
