eval "$(starship init zsh)"
eval "$(direnv hook zsh)"
alias git='LANG=en_US.UTF-8 git'
export COLORTERM=truecolor
bindkey '^[[1;3D' backward-word
bindkey '^[[1;3C' forward-word
function mkcd() {
    mkdir -p "$1" && cd "$1"
}
function cdrm() {
    local dir="$(pwd)"
    cd .. && rm -r "$dir"
}
function "cd ..."() {
    cd ../..
}
function "cd ...."() {
    cd ../../..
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
        *)
            builtin cd "$@"
            ;;
    esac
}
