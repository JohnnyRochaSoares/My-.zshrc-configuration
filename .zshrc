function fix_cursor() {
  echo -ne '\e[6 q'
}
precmd_functions+=(fix_cursor)
eval "$(starship init zsh)"
alias git='LANG=en_US.UTF-8 git'
export COLORTERM=truecolor
setopt interactivecomments
bindkey '^[[1;3D' backward-word
bindkey '^[[1;3C' forward-word
function mkcd() {
    mkdir -p "$1" && cd "$1"
}
function cdrm() {
    local dir="$(pwd)"

    printf 'Permanently delete "%s"? [y/N] ' "$dir"
    read -r answer

    if [[ "$answer" == [yY] ]]; then
        cd .. && rm -r -- "$dir"
    else
        echo "Cancelled."
    fi
}
cd() {
    case "$1" in
        ...)
            builtin cd ../..
            ;;
        ....)
            builtin cd ../../..
            ;;
        .....)
            builtin cd ../../../..
            ;;
        ......)
            builtin cd ../../../../..
            ;;
        *)
            builtin cd "$@"
            ;;
    esac
}
if [[ -n "$NVIM" ]] && command -v nvr >/dev/null 2>&1; then
    nvim() {
        if (( $# == 0 )); then
            command nvim
            return
        fi

        nvr -l "$@" && exit
    }
fi

