{ pkgs, ... }:
let
  # Backport of NixOS/nixpkgs#596428; drop once it reaches nixos-unstable
  discord = pkgs.discord.override {
    unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
      postInstall = old.postInstall + ''
        app=$out/opt/Discord
        jq --arg root "$app/modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
          $app/resources/build_info.json > build_info.json
        install -m444 build_info.json $app/resources/build_info.json
      '';
    });
  };
in
{
  home.packages = with pkgs; [
    ripgrep
    nodejs
    gcc
    claude-code
    gnumake # telescope-fzf-native.nvim build step
    swaylock
    playerctl
    brightnessctl
    orca
    prismlauncher
    protontricks
    p7zip
    discord
    gh
    statix
    deadnix
    shellcheck
    jq
    fd
    taplo
    difftastic
    nvd
    nix-diff
    nix-tree
    nh
    satty
    obsidian
    a2ps
    ghostscript
    gimp
    depotdownloader
  ];
}
