# .zprofile

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi

export PATH

export HISTFILE="$HOME/.zsh_history"
setopt HIST_IGNORE_ALL_DUPS   # erasedups
setopt HIST_IGNORE_DUPS       # ignoreboth (ignoredups)
setopt HIST_IGNORE_SPACE      # ignoreboth (ignorespace)
HISTSIZE=1000000
SAVEHIST=1000000

export FZF_CTRL_T_OPTS="
  --walker-skip .git,node_modules,target
  --preview 'bat -n --color=always {}'
  --bind 'ctrl-/:toggle-preview,ctrl-y:execute-silent(echo {} | clipboard)+abort'"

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

[[ -f $HOME/.nix-profile/etc/profile.d/hm-session-vars.sh ]] && source "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"


# If running from tty1 start sway
# [ "$(tty)" = "/dev/tty1" ] && exec start-sway

# Auto-launch Sway on TTY1 login
# if [ "$(tty)" = "/dev/tty1" ]; then
#     read -p "Start Sway? [y]es or [n]o: " -n 1 -r
#     echo
#     if [[ $REPLY =~ ^[Yy]$ ]]; then
#         exec start-sway
#     fi
# fi
