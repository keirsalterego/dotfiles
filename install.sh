#!/bin/bash
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Symlinking dotfiles from $DOTFILES_DIR"

link_file() {
    local src="$1"
    local dest="$2"
    if [ -f "$dest" ] && [ ! -L "$dest" ]; then
        echo "  Backing up $dest -> $dest.bak"
        mv "$dest" "$dest.bak"
    fi
    ln -sf "$src" "$dest"
    echo "  Linked $src -> $dest"
}

link_file "$DOTFILES_DIR/.zshrc"       "$HOME/.zshrc"
link_file "$DOTFILES_DIR/.gitconfig"    "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/.tmux.conf"    "$HOME/.tmux.conf"
link_file "$DOTFILES_DIR/.aliases"      "$HOME/.aliases"
link_file "$DOTFILES_DIR/.functions"    "$HOME/.functions"

if [ -d "$DOTFILES_DIR/bin" ]; then
    mkdir -p "$HOME/bin"
    for script in "$DOTFILES_DIR/bin/"*; do
        chmod +x "$script"
        name=$(basename "$script")
        ln -sf "$script" "$HOME/bin/$name"
        echo "  Linked bin/$name"
    done
fi

echo ""
echo "Done. Restart your shell or run: source ~/.zshrc"
