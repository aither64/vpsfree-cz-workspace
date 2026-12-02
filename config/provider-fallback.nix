{
  schema = 1;
  maxTransitionsPerChain = 1;
  rules = [
    {
      id = "cyber-to-subscription-daybreak";
      backend = "codex";
      from.providers = [
        "codex-lb"
        "openai"
      ];
      on = [ "cyber_policy" ];
      target = {
        provider = "openai";
        model = "gpt-daybreak-blue-latest";
      };
      continue = true;
    }
  ];
}
