if status is-interactive
    # Commands to run in interactive sessions can go here
    set -g fish_greeting

    fish_config theme choose tuf-red

    # Vi key bindings
    fish_vi_key_bindings
    bind -M insert \cl clear-screen

    # Editor
    set -gx EDITOR nvim

    # Aliases (using abbr-free, function-backed aliases)
    alias ll 'eza --icons=always -alF'
    alias la 'eza --icons=always -A'
    alias l 'eza --icons=always -CF'
    alias ls 'eza --icons=always'

    alias fan 'echo 2 | sudo tee /sys/devices/platform/asus-nb-wmi/throttle_thermal_policy'
    alias cmatrix 'cmatrix -sB -u 10 -C red'
    alias c clear
    alias dot apply_dotfiles
    alias lg lazygit

    # Prompt, fuzzy finder, directory jumping
    starship init fish | source
    fzf --fish | source
    zoxide init --cmd cd fish | source

    # SSH key management
    if type -q keychain
        keychain --noask -q --eval id_ed25519 | source
    end
end

function apply_dotfiles
    pushd ~/.dotfiles
    stow .
    popd
end
