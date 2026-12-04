#!/bin/sh
set -eu

DOTFILES_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"
MODE=""

usage() {
  cat <<EOF
Usage: ./install.sh [OPTION]

Deploy dotfiles from $DOTFILES_DIR to \$HOME and \$HOME/.config.

Options:
  --stow    Symlink configs using GNU Stow (default; stays synced with repo)
  --copy    Copy configs directly as standalone files (detached from repo)
  -h, --help
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --stow) MODE="stow"; shift ;;
    --copy) MODE="copy"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; usage; exit 1 ;;
  esac
done

if [ -z "$MODE" ]; then
  printf 'Choose deployment mode:\n'
  printf '  1) Symlink with GNU Stow (syncs with repo)\n'
  printf '  2) Copy files directly (standalone, detached from repo)\n'
  printf 'Enter choice [1/2] (default: 1): '
  read -r choice
  case "${choice:-1}" in
    1) MODE="stow" ;;
    2) MODE="copy" ;;
    *) printf 'Invalid choice.\n' >&2; exit 1 ;;
  esac
fi

if [ "$MODE" = "stow" ] && ! command -v stow >/dev/null 2>&1; then
  printf "Error: 'stow' is not installed. Install GNU Stow or run with --copy.\n" >&2
  exit 1
fi

mkdir -p "$HOME/.config"

backup_and_clear() {
  target="$1"
  if [ -L "$target" ]; then
    rm "$target"
  elif [ -e "$target" ]; then
    mkdir -p "$BACKUP_DIR"
    printf 'Backing up existing %s -> %s/\n' "$target" "$BACKUP_DIR"
    mv "$target" "$BACKUP_DIR/"
  fi
}

# Clear any conflicting targets in $HOME
for item in "$DOTFILES_DIR/home"/.* "$DOTFILES_DIR/home"/*; do
  base=$(basename -- "$item")
  case "$base" in
    .|..) continue ;;
  esac
  [ -e "$item" ] || [ -L "$item" ] || continue
  backup_and_clear "$HOME/$base"
done

# Clear any conflicting targets in $HOME/.config
for item in "$DOTFILES_DIR/config"/.* "$DOTFILES_DIR/config"/*; do
  base=$(basename -- "$item")
  case "$base" in
    .|..) continue ;;
  esac
  [ -e "$item" ] || [ -L "$item" ] || continue
  backup_and_clear "$HOME/.config/$base"
done

cd -- "$DOTFILES_DIR"

if [ "$MODE" = "stow" ]; then
  printf 'Deploying via GNU Stow...\n'
  stow -t "$HOME" home
  stow -t "$HOME/.config" config
  printf 'Done! Configs are symlinked to %s.\n' "$DOTFILES_DIR"
else
  printf 'Deploying via direct copy...\n'
  cp -Rp "$DOTFILES_DIR/home/." "$HOME/"
  cp -Rp "$DOTFILES_DIR/config/." "$HOME/.config/"
  printf 'Done! Configs copied as standalone files.\n'
fi
