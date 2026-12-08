if set -q STARSHIP_CONFIG; and test "$STARSHIP_CONFIG" = "$HOME/.config/starship/config.toml"
    # Migrate the path exported by shells started before the OS-split deployment.
    set -gx STARSHIP_CONFIG "$HOME/.config/starship.toml"
end

if status is-interactive; and type -q starship
    starship init fish | source
end
