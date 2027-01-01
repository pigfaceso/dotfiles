#!/usr/bin/env sh

DOTFILES_DIR="$HOME/.config/dotfiles"
LOCAL_CONFIG_DIR="$HOME/.config"
LOCAL_BIN_DIR="$HOME/.local/bin"

# Local binary/script path
ln -s $DOTFILES_DIR/scripts/tmux-sessionizer $LOCAL_BIN_DIR
ln -s $DOTFILES_DIR/scripts/magick-1-inch $LOCAL_BIN_DIR
ln -s $DOTFILES_DIR/scripts/tmux-start $LOCAL_BIN_DIR

# Home path
ln -s $DOTFILES_DIR/bash/.git-prompt.sh $HOME
ln -s $DOTFILES_DIR/bash/.bash_profile $HOME
ln -s $DOTFILES_DIR/bash/.bashrc $HOME
ln -s $DOTFILES_DIR/bash/.inputrc $HOME
ln -s $DOTFILES_DIR/zsh/.zshrc $HOME
ln -s $DOTFILES_DIR/zsh/.zprofile $HOME

# Config path
ln -s $DOTFILES_DIR/sway $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/swaylock $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/swayzoom $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/waybar $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/kanshi $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/dunst $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/xdg-desktop-portal-wlr $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/alacritty $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/ghostty $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/foot $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/rofi $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/lazygit $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/tmux $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/nvim $LOCAL_CONFIG_DIR
ln -s $DOTFILES_DIR/concord/config.toml $LOCAL_CONFIG_DIR/concord
ln -s $DOTFILES_DIR/nnn/nnn.conf $LOCAL_CONFIG_DIR/nnn
ln -s $DOTFILES_DIR/nnn/plugins $LOCAL_CONFIG_DIR/nnn
ln -s $DOTFILES_DIR/kew/kewrc $LOCAL_CONFIG_DIR/kew
