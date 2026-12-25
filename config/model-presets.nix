let
  standard = {
    sol = "gpt-6.2-sol";
    astra = "gpt-6.3-astra";
  };
  daybreak = {
    sol = "gpt-6.1-sol";
    astra = "gpt-6-astra";
  };
  # Resolve overrides here so the CLI and the paired viewer get the same policy.
  overrides = {
    codex = { };
    snajpagent = { };
    # Pi's direct subscription catalog currently offers only one team model.
    pi = "gpt-6-sol";
  };
  projection =
    override:
    let
      selected = daybreak // override;
    in
    assert builtins.all (model: builtins.match "[A-Za-z0-9][A-Za-z0-9.-]*" model != null)
      [ standard.sol standard.astra selected.sol selected.astra ];
    assert standard.sol != standard.astra;
    "roles1_${standard.sol}_${selected.sol}_${standard.astra}_${selected.astra}";
  codex = projection overrides.codex;
  snajpagent = projection overrides.snajpagent;
in
{
  inherit standard daybreak;
  # The runtime requires canonical field order and a final newline.
  policy = offerCodex:
    assert builtins.stringLength codex <= 128 && builtins.stringLength snajpagent <= 128;
    ''{"schema":3,"model":"${overrides.pi}","codexPolicy":"${codex}","offerCodex":${builtins.toJSON offerCodex},"snajpagentPolicy":"${snajpagent}"}'' + "\n";
}
