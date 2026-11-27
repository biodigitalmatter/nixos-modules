# SPDX-FileCopyrightText: (C) 2026 Anton Tetov Johansson <anton@tetov.se>
# SPDX-License-Identifier: GPL-3.0-or-later
{ lib, ... }: {
  options.modules = lib.mkOption {
    default = { };
    type = with lib.types; lazyAttrsOf (lazyAttrsOf deferredModule);
  };
}
