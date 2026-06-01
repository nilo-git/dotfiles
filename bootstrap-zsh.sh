#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="${SCRIPT_DIR}/.config/zsh"
DST_DIR="${HOME}/.config/zsh"
PLUGINS_DIR="${DST_DIR}/plugins"

mkdir -p "${DST_DIR}"
cp -f "${SRC_DIR}/.zshrc" "${DST_DIR}/"
cp -f "${SRC_DIR}/.zshenv" "${DST_DIR}/"
cp -f "${SRC_DIR}/aliases.zsh" "${DST_DIR}/"
cp -f "${SRC_DIR}/bindings.zsh" "${DST_DIR}/"
cp -f "${SRC_DIR}/functions.zsh" "${DST_DIR}/"
cp -f "${SRC_DIR}/fzf.zsh" "${DST_DIR}/"
cp -f "${SRC_DIR}/plugins.zsh" "${DST_DIR}/"
cp -f "${SRC_DIR}/prompt.zsh" "${DST_DIR}/"
cp -f "${SRC_DIR}/starship.toml" "${DST_DIR}/"

# Säkerställ att zsh använder ~/.config/zsh
if [ ! -f "${HOME}/.zshenv" ] || ! grep -q 'ZDOTDIR="$HOME/.config/zsh"' "${HOME}/.zshenv"; then
  cat > "${HOME}/.zshenv" << 'EOT'
export ZDOTDIR="$HOME/.config/zsh"
[ -f "$ZDOTDIR/.zshenv" ] && source "$ZDOTDIR/.zshenv"
EOT
fi

mkdir -p "${PLUGINS_DIR}"

clone_if_missing() {
  local repo="$1"
  local dir="$2"
  if [ ! -d "${dir}/.git" ]; then
    git clone --depth=1 "${repo}" "${dir}"
  fi
}

clone_if_missing "https://github.com/zsh-users/zsh-autosuggestions" \
  "${PLUGINS_DIR}/zsh-autosuggestions"

clone_if_missing "https://github.com/zsh-users/zsh-history-substring-search" \
  "${PLUGINS_DIR}/zsh-history-substring-search"

clone_if_missing "https://github.com/zdharma-continuum/fast-syntax-highlighting" \
  "${PLUGINS_DIR}/fast-syntax-highlighting"

clone_if_missing "https://github.com/jeffreytse/zsh-vi-mode" \
  "${PLUGINS_DIR}/zsh-vi-mode"

echo "Done: zsh config restored and plugins installed."
echo "Restart terminal or run: exec zsh"
