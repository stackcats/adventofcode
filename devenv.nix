{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{
  languages.elixir = {
    enable = true;
    mix.deps.enable = true;
  };
}
