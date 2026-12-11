set -x CARGO_HOME $HOME/.cargo

fish_add_path "$CARGO_HOME/bin"

if test -e $CARGO_HOME/env.fish
    source $CARGO_HOME/env.fish
end
