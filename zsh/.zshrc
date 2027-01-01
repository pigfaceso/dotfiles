# .zshrc
[[ -o interactive ]] || return

# Source file
# (zsh already reads /etc/zshrc for interactive shells)
set -a
[[ -f $HOME/.api-keys ]] && source $HOME/.api-keys
[[ -f $HOME/.config/nnn/nnn.conf ]] && source $HOME/.config/nnn/nnn.conf
set +a

# Disable Ctrl-s, Ctrl-q default keybind (stop,resume)
stty -ixon

# Vi mode
# bindkey -v

# Shell options
setopt APPEND_HISTORY

# Alias
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias ls="ls --color=auto --group-directories-first"
alias cl="clear"
[[ -n $(command -v nvim) ]] && alias vi="nvim"
[[ -n $(command -v nvim) ]] && alias vim="nvim"
[[ -n $(command -v nnn) ]] && alias n="nnn"
[[ -n $(command -v workmux) ]] && alias wm="workmux"
[[ -n $(command -v glow) ]] && alias glow="glow -p"

# Prompt
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' git:(%b)'
setopt PROMPT_SUBST
PROMPT='%n@%m:%~%F{240}${vcs_info_msg_0_}%f
[%?]%# '

# Source programs
[[ -n $(command -v fzf) ]] && eval "$(fzf --zsh)"
[[ -n $(command -v direnv) ]] && eval "$(direnv hook zsh)"
[[ -n $(command -v zoxide) ]] && eval "$(zoxide init --cmd cd zsh)"
# [[ -n $(command -v starship) ]] && eval "$(starship init zsh)"

# Keybind
bindkey '^R' history-incremental-search-backward
bindkey -s '^F' 'tmux-sessionizer\n'
(( $+functions[fzf-file-widget] )) && bindkey '^O' fzf-file-widget

# Function
# function cd() {
#   __zoxide_z "$@" && ls
# }
#
# function cdi() {
#   __zoxide_zi "$@" && ls
# }

# Start tmux
# if [[ -z $TMUX ]]; then
#   tmux attach -t $USER 2> /dev/null || tmux new -s $USER
# fi

# if [[ -z $TMUX ]]; then
#   tmux attach 2> /dev/null
# fi
