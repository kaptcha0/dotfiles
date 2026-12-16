{
  config,
  lib,
  pkgs,
  ...
}:
let
  models = [
    "qwen3.5:9b"
    "gemma4:e2b"
  ];
  model = builtins.elemAt models 0;
  ctx = 32768;
in
{
  options.agents.enable = lib.mkEnableOption "enable ai agents";
  config = lib.mkIf config.agents.enable {
    home.sessionVariables = {
      ANTHROPIC_BASE_URL = "http://localhost:11434/v1";
      ANTHROPIC_AUTH_TOKEN = "ollama"; # Required to bypass the login check
      ANTHROPIC_MODEL = model; # Or your preferred local model
    };

    services.ollama = {
      enable = true;
      port = 11434;
      environmentVariables = {
          OLLAMA_CONTEXT_LENGTH = "32768";
          OLLAMA_FLASH_ATTENTION = "1";
          OLLAMA_MAX_LOADED_MODELS = "1"; # you're tight on RAM
        };
    };

    programs.claude-code = {
      enable = true;
    };

    programs.opencode = {
      enable = true;
      mutableSettings = true;
      tui = lib.mkForce { }; # OpenCode 2 ignores tui.json
      cli.theme.name = "stylix";
      settings = {
        permission = {
          "*" = "allow";
          "edit" = "ask";
          "bash" = "ask";
          "task" = "ask";
          "skill" = "ask";
          "webfetch" = "ask";
          "external_directory" = "ask";
        };

        model = "ollama/${model}";

        provider.ollama = {
          npm = "@ai-sdk/openai-compatible";
          name = "Local LLM";
          options.baseURL = "http://localhost:11434/v1";

          models = {
            "qwen3.5:9b" = {
              name = "Qwen 3.5";

              limit = {
                context = ctx;
                output = 8192;
              };
            };

            "gemma4:e2b" = {
              name = "Gemma 4";

              limit = {
                context = ctx;
                output = 8192;
              };
            };
          };
        };

        mcp = {
          capacities = {
            type = "remote";
            url = "https://api.capacities.io/mcp";
          };
        };
      };
    };

    home.shellAliases = {
      ccode = "${config.services.ollama.package}/bin/ollama launch claude --model ${model}";
      ocode = "EDITOR=\"${config.home.sessionVariables.EDITOR}\" ollama launch opencode --model ${model}";
    };

    home.packages = with pkgs; [
      (lib.mkIf stdenv.hostPlatform.isLinux open-webui)
    ];
  };
}
