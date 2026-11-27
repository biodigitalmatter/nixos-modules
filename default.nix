# SPDX-FileCopyrightText: (C) 2026 Anton Tetov Johansson <anton@tetov.se>
# SPDX-License-Identifier: GPL-3.0-or-later
{
  system ? if (builtins ? currentSystem) then builtins.currentSystem else "x86_64-linux",
  inputsOverrides ? { },
}:
let
  sources = import ./nix/tamal { inherit system; };
  with-inputs = import sources.with-inputs sources [
    inputsOverrides
  ];
in
with-inputs (
  inputs:
  let
    inherit (inputs.nixpkgs) lib;

    moduleEvaluation = lib.evalModules {
      specialArgs = {
        inherit inputs lib;
      };
      modules = [
        ./nix/modules/default.nix
        (inputs.import-tree ./nix/modules)
      ];
    };

    modules = moduleEvaluation.config.modules;
  in
  {
    inherit modules;
  }
)
