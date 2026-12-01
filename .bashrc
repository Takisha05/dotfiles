[[ $- != *i* ]] && return

HISTCONTROL=ignoreboth

HISTSIZE=1000
HISTFILESIZE=2000

alias ll='eza --icons=always -alF'
alias la='eza --icons=always -A'
alias l='eza --icons=always -CF'
alias ls="eza --icons=always"

set -o vi
bind -m vi-insert "\\C-L":clear-screen
export EDITOR=nvim
eval "$(starship init bash)"
eval "$(fzf --bash)"
eval "$(zoxide init --cmd cd bash)"
alias fan="echo 2 | sudo tee /sys/devices/platform/asus-nb-wmi/throttle_thermal_policy"
alias cmatrix="cmatrix -sB -u 10 -C red"
alias c="clear"
alias dot="apply_dotfiles"
alias lg="lazygit"

apply_dotfiles() {
  pushd ~/.dotfiles
  stow .
  popd
}

eval "$(keychain --noask -q --eval id_ed25519)"
