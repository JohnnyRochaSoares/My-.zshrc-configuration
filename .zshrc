eval "$(starship init zsh)"
eval "$(direnv hook zsh)"
alias git='LANG=en_US.UTF-8 git'
bindkey '^[^?' backward-kill-word
function mkcd() {
    mkdir -p "$1" && cd "$1"
}
function cdrm() {
    local dir="$(pwd)"
    cd .. && rm -rf "$dir"
}
