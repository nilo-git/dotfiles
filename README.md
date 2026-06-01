# dotfiles

[![GitHub last commit](https://img.shields.io/github/last-commit/nilo-git/dotfiles/master?style=for-the-badge)](https://github.com/nilo-git/dotfiles/commits/master)
[![GitHub repo size](https://img.shields.io/github/repo-size/nilo-git/dotfiles?style=for-the-badge)](https://github.com/nilo-git/dotfiles)
[![Shell](https://img.shields.io/badge/Shell-Zsh-89e051?style=for-the-badge&logo=gnu-bash&logoColor=white)](https://www.zsh.org/)
[![Platform](https://img.shields.io/badge/Platform-Linux-informational?style=for-the-badge)](#)

Personal, modular Zsh setup with a bootstrap installer for fast recovery after a fresh OS install.

---

## What this repo does

- Stores my Zsh config in `~/.config/zsh`
- Installs required Zsh plugins automatically
- Restores my shell setup with one command
- Uses XDG-friendly paths (`~/.config`, `~/.cache`, `~/.local/state`)

---

## One-click install

> Run this on a fresh machine:

```bash
bash -c 'set -e; git clone https://github.com/nilo-git/dotfiles.git "$HOME/dotfiles" && bash "$HOME/dotfiles/bootstrap-zsh.sh" && exec zsh'
```

## Manual install

```bash
git clone https://github.com/nilo-git/dotfiles.git "$HOME/dotfiles"
bash "$HOME/dotfiles/bootstrap-zsh.sh"
exec zsh
```

Repository layout
```.
├── .config/zsh/
│   ├── .zshenv
│   ├── .zshrc
│   ├── aliases.zsh
│   ├── bindings.zsh
│   ├── functions.zsh
│   ├── fzf.zsh
│   ├── plugins.zsh
│   ├── prompt.zsh
│   └── starship.toml
├── bootstrap-zsh.sh
└── .gitignore
```

Installed plugins
The bootstrap script installs these if they are missing:
- zsh-autosuggestions
- zsh-history-substring-search
- fast-syntax-highlighting
- zsh-vi-mode

Requirements
Required
- zsh
- git
- internet connection (for plugin clone/install)
Optional but recommended
- starship
- zoxide
- fzf
- fd
- eza
- bat
- ripgrep
- nvm

Update workflow
cd "$HOME/dotfiles"
git add .
git commit -m "Update zsh config"
git push

Security
Never commit secrets (tokens, API keys, private keys).
A safe pattern is to keep local-only values in ~/.zsh_secrets:
[ -f ~/.zsh_secrets ] && source ~/.zsh_secrets
And keep secret files in .gitignore.

Notes
- This setup uses ZDOTDIR="$HOME/.config/zsh".
- Runtime/cache/history files are intentionally not versioned.

License
Personal dotfiles repo.  
Feel free to fork and adapt for your own setup.
