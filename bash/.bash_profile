# .bash_profile

# Get the aliases and functions
if [ -f ~/.bashrc ]; then
    . ~/.bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi

export PATH

export HISTFILE="$HOME/.bash_history"
export HISTCONTROL="erasedups:ignoreboth"
export HISTFILESIZE=-1
export HISTSIZE=-1
export HISTIGNORE="..:...:....:pwd:ls:ll:l:cd:clear:exit:history:hostname:date:vi:vim:nvim:make:tmux-sessionizer:kew"
export SUDO_EDITOR=vi
export EDITOR=nvim
export VISUAL=nvim
export WWW_HOME="https://lite.duckduckgo.com/lite/"

export FZF_CTRL_T_OPTS="
  --walker file,follow,hidden
  --walker-skip .git,node_modules,target
  --preview 'bat -n --color=always {}'
  --bind 'ctrl-/:toggle-preview,ctrl-y:execute-silent(echo {} | clipboard)+abort'"

[[ -f $HOME/.nix-profile/etc/profile.d/hm-session-vars.sh ]] && source "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"

# Start ssh socket / ssh agent
if [ -z "$SSH_AUTH_SOCK" ]; then
    export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
fi

if ! ssh-add -l >/dev/null 2>&1; then
    if [ $? -eq 2 ]; then
        rm -f "$SSH_AUTH_SOCK"
        ssh-agent -a "$SSH_AUTH_SOCK" >/dev/null
    fi
fi

# Auto-launch Sway on TTY1 login
# if [ "$(tty)" = "/dev/tty1" ]; then
#     read -p "Start Sway? [y]es or [n]o: " -n 1 -r
#     echo
#     if [[ $REPLY =~ ^[Yy]$ ]]; then
#         exec start-sway
#     fi
# fi
