#!/bin/sh
set -eu

# Leave the user's login shell and existing clones unchanged.
zsh_dir=${ZSH:-"$HOME/.oh-my-zsh"}
custom=${ZSH_CUSTOM:-"$zsh_dir/custom"}
install_repo() {
    if [ -e "$2" ]; then
        printf 'Keeping %s\n' "$2"
    else
        git clone --depth=1 "https://github.com/$1.git" "$2"
    fi
}
install_repo ohmyzsh/ohmyzsh "$zsh_dir"
mkdir -p "$custom/themes" "$custom/plugins"
install_repo romkatv/powerlevel10k "$custom/themes/powerlevel10k"
for plugin in zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search; do
    install_repo "zsh-users/$plugin" "$custom/plugins/$plugin"
done
