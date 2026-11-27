# SPDX-FileCopyrightText: (C) 2026 Anton Tetov Johansson <anton@tetov.se>
# SPDX-License-Identifier: GPL-3.0-or-later
{ lib, ... }: {
  modules.nixos = {
    "infra/localLlm" = { ... }: {
      services = {
        ollama = {
          enable = true;
          loadModels = [
            "qwen3:30b-a3b" # bit above vram
            "qwen3:14b"
            "qwen3:14b-q8_0" # near full precision, still fits
            "qwen3:8b"
            "nomic-embed-text:latest"
          ];
          environmentVariables = {
            OLLAMA_CONTEXT_LENGTH = "32768";
          };
        };
        open-webui = {
          enable = true;
          port = 11111;
          host = "0.0.0.0";
          environment = {
            OLLAMA_API_BASE_URL = lib.mkDefault "http://127.0.0.1:11434";
            WEBUI_AUTH = "False";
          };
        };
      };
    };
    "infra/localLlm/cuda" = { pkgs, ... }: {
      services.ollama.package = pkgs.ollama-cuda;
    };
  };
}
