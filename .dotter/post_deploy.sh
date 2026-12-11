{{#if dotter.windows}}
{{{include_template ".dotter/post_deploy.bat"}}}
{{else}}
#!/bin/sh
set -eu

{{#if dotter.packages.git}}
# Keep automatic `git config --global` writes out of the versioned XDG config.
# Existing local settings (or symlinks owned by another setup) are left alone.
if [ -f "$HOME/.config/git/config" ] && [ ! -e "$HOME/.gitconfig" ] && [ ! -L "$HOME/.gitconfig" ]; then
    (set -C; printf '%s\n' '# Local Git settings; tools may edit this file with git config --global.' > "$HOME/.gitconfig")
fi
{{/if}}
{{/if}}
