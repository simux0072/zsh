#  Startup 
# Commands to execute on startup (before the prompt is shown)

# Personal tmux behavior from ~/Github/zsh. These variables must be defined
# before Oh My Zsh loads its tmux plugin. Do not auto-attach when SSH itself
# was launched from a tmux pane: attaching the same server inside one of its
# own panes creates a recursive display and corrupts the terminal scroll area.
case ${TERM:-} in
    tmux*|screen*)
        ZSH_TMUX_AUTOSTART=false
        ZSH_TMUX_AUTOCONNECT=false
        ZSH_TMUX_AUTOQUIT=false
        ZSH_TMUX_FIXTERM=false
        ;;
    *)
        ZSH_TMUX_AUTOSTART=true
        ZSH_TMUX_AUTOCONNECT=true
        ZSH_TMUX_AUTOQUIT=true
        ZSH_TMUX_FIXTERM=true
        ;;
esac
ZSH_TMUX_UNICODE=true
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

#   Overrides 
# HYDE_ZSH_NO_PLUGINS=1 # Set to 1 to disable loading of oh-my-zsh plugins, useful if you want to use your zsh plugins system 
# unset HYDE_ZSH_PROMPT # Uncomment to unset/disable loading of prompts from HyDE and let you load your own prompts
# HYDE_ZSH_COMPINIT_CHECK=1 # Set 24 (hours) per compinit security check // lessens startup time
# HYDE_ZSH_OMZ_DEFER=1 # Set to 1 to defer loading of oh-my-zsh plugins ONLY if prompt is already loaded

if [[ ${HYDE_ZSH_NO_PLUGINS} != "1" ]]; then
    #  OMZ Plugins 
    # manually add your oh-my-zsh plugins here
    plugins=(
        "sudo"
        "tmux"
    )
fi
