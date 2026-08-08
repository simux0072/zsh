# Let Yazi change the working directory of the current shell when it exits.
# Use `y` for this behavior; `yazi` keeps its normal behavior.
if command -v yazi >/dev/null 2>&1; then
    function y() {
        local cwd_file cwd
        cwd_file="$(mktemp -t yazi-cwd.XXXXXX)" || return

        command yazi "$@" --cwd-file="$cwd_file"
        IFS= read -r -d '' cwd < "$cwd_file"
        command rm -f -- "$cwd_file"

        if [[ -n "$cwd" && "$cwd" != "$PWD" && -d "$cwd" ]]; then
            builtin cd -- "$cwd"
        fi
    }
fi
