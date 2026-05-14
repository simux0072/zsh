#  Startup 
# Commands to execute on startup (before the prompt is shown)
ZSH_THEME="catppuccin"
#   Overrides 
# HYDE_ZSH_NO_PLUGINS=1 # Set to 1 to disable loading of oh-my-zsh plugins, useful if you want to use your zsh plugins system 
# unset HYDE_ZSH_PROMPT # Uncomment to unset/disable loading of prompts from HyDE and let you load your own prompts
# HYDE_ZSH_COMPINIT_CHECK=1 # Set 24 (hours) per compinit security check // lessens startup time
# HYDE_ZSH_OMZ_DEFER=1 # Set to 1 to defer loading of oh-my-zsh plugins ONLY if prompt is already loaded

# Tmux plugin config — must be set BEFORE oh-my-zsh loads the plugin
ZSH_TMUX_AUTOSTART=true          # auto-start tmux on shell open
ZSH_TMUX_AUTOCONNECT=true        # attach to existing session if one exists
ZSH_TMUX_AUTOQUIT=true           # exit shell when tmux session exits
ZSH_TMUX_FIXTERM=true            # set $TERM correctly inside tmux
ZSH_TMUX_UNICODE=true            # enable unicode (-u flag, good for kitty)

if [[ ${HYDE_ZSH_NO_PLUGINS} != "1" ]]; then
    #  OMZ Plugins 
    # manually add your oh-my-zsh plugins here
    plugins=(
        "sudo"
        "tmux"
    )
fi

 # Set up fzf key bindings and fuzzy completion
#eval "$(fzf --zsh)"
#
## --- Use fd instead of fzf ---
#
#export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
#export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
#export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"
#
#_fzf_compgen_path() {
#  fd --hidden --exclude .git . "$1"
#}
#
#_fzf_compgen_dir() {
#  fd --type=d --hidden --exclude .git . "$1"
#}
#
#export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always --line-range :500 {}'"
#export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"
#
#_fzf_comprun() {
#  local command=$1
#  shift
#
#  case "$command" in
#    cd)           fzf --preview 'eza --tree --color=always {} | head -200' "$@" ;;
#    export|unset) fzf --preview "eval 'echo \$' {}"       "$@" ;;
#    ssh)          fzf --preview 'dig {}'                  "$@" ;;
#    *)            fzf --preview "--preview 'bat -n --color=always --line-range :500 {}'" "$@" ;;
#  esac
#}


# Setup eza as better ls
alias ls="eza --color=always --long --git --no-filesize --icons=always --no-time --no-user --no-permissions"

# Setup auto start tmux session
#if [ -z "$TMUX" ]; then
#    # We do NOT use 'exec' here so if tmux fails, we still have a shell.
#    tmux -u new-session -A -s default
#    # Logic: If tmux ran successfully and you intentionally quit it, 
#    # exit the ssh session automatically (fixing the double-exit issue).
#    # If tmux crashed (exit code != 0), stay in the shell so you can debug.
#    if [ $? -eq 0 ]; then
#        exit
#    fi
#fi
# ---- TheFuck ----
#
# thefuck alias
eval $(thefuck --alias)
eval $(thefuck --alias fk)

# Set up zoxide and bind it to "cd" command
eval "$(zoxide init --cmd cd zsh)"
 
# Check if the interactive shell option is set
if [[ $- == *i* ]]; then
    # This is a good place to load graphic/ascii art, display system information, etc.
    if command -v pokego >/dev/null; then
        pokego --no-title -r 1,3,6
    elif command -v pokemon-colorscripts >/dev/null; then
        pokemon-colorscripts --no-title -r 1,3,6
    elif command -v fastfetch >/dev/null; then
        if do_render "image"; then
            fastfetch --logo-type kitty
        fi
    fi
fi

# ZVM Variables
export ZVM_INSTALL="$HOME/.zvm/self"
export PATH="$PATH:$HOME/.zvm/bin"
export PATH="$PATH:$ZVM_INSTALL/"
