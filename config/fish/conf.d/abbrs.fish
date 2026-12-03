# this is only relevant for interactive usage
if not status is-interactive
    return
end

# abbreviations:
abbr cmd command
if command --query nmcli
    abbr nmup nmcli connection up
    abbr nmdown nmcli connection down
end
if command --query nix
    abbr --set-cursor "," "nix shell --impure nixpkgs#%"
    abbr --set-cursor "." "nix run --impure nixpkgs#%"
    if grep /etc/os-release -e "^ID=nixos" --quiet
        abbr --set-cursor "addpkg" "nix profile install --impure karuipkgs#nixosConfigurations.$(hostname).pkgs.%"
    else
        abbr --set-cursor "addpkg" "nix profile install --impure karuipkgs#homeConfigurations.$(whoami)@$(hostname).pkgs.%"
    end
end
