# Termius can disagree with Linux about the display width of Nerd Font glyphs.
# Use a width-safe HyDE-coloured Starship prompt for SSH and tmux panes. Local
# HyDE sessions outside tmux still fall through to the current HyDE prompt.
typeset _remote_mosh_session=
if [[ -r "/proc/${PPID}/comm" ]] && [[ "$(<"/proc/${PPID}/comm")" == "mosh-server" ]]; then
    _remote_mosh_session=1
fi

if [[ -n "${SSH_CONNECTION:-}" || -n "${SSH_TTY:-}" || -n "${TMUX:-}" || -n "${MOSH_SESSION:-}" || -n "${_remote_mosh_session}" ]]; then
    export STARSHIP_CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/starship"
    export STARSHIP_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/starship/ssh.toml"
    eval "$(starship init zsh)"
    return 0
fi

return 1
