if status is-interactive
    # Commands to run in interactive sessions can go here

    # No greeting
    set fish_greeting

    # User-local binaries (eza etc.)
    fish_add_path "$HOME/.local/bin"

    # Starship prompt
    if test "$TERM" != linux
        starship init fish | source
    end

    # Clear screen AND wipe scrollback
    alias clear "printf '\033[2J\033[3J\033[1;1H'"

    # Colored listing with icons (eza: https://github.com/eza-community/eza)
    if test "$TERM" != linux
        alias ls 'eza --icons'
    end
end