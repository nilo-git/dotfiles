# =========================
# Custom Functions (migrated from old .zshrc)
# =========================

# Skapa mapp och gå in i den
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Snabb projektväljare med fzf
proj() {
  local dir
  dir=$(find "$HOME" -maxdepth 4 -type d \
    \( -name node_modules -o -name .git -o -name .cache -o -name .local \) -prune -o -type d -print 2>/dev/null | fzf)

  [ -n "$dir" ] && cd "$dir"
}

# Starta dev-server smart
devup() {
  if [ ! -f package.json ]; then
    echo "❌ Ingen package.json hittades här."
    return 1
  fi

  echo "🚀 Startar dev-server..."

  if command -v pnpm >/dev/null && [ -f pnpm-lock.yaml ]; then
    pnpm dev
  elif command -v bun >/dev/null && [ -f bun.lockb ]; then
    bun dev
  elif [ -f yarn.lock ]; then
    yarn dev
  else
    npm run dev
  fi
}

# Git: add + commit + push
gac() {
  if [ -z "$1" ]; then
    echo "❌ Användning: gac \"commit message\""
    return 1
  fi

  git add .
  git commit -m "$1"
  git push
}

# Git dashboard
ginfo() {
  echo " Branch:"
  git branch --show-current

  echo ""
  echo " Status:"
  git status --short

  echo ""
  echo "󰊢 Senaste commits:"
  git log --oneline -5
}

# Backup av viktig config
backup-configs() {
  local dest="$HOME/Backups/configs-$(date +%Y-%m-%d_%H-%M-%S)"
  mkdir -p "$dest"

  cp -r ~/.zshrc "$dest/" 2>/dev/null
  cp -r ~/.config/ghostty "$dest/" 2>/dev/null
  cp -r ~/.config/starship.toml "$dest/" 2>/dev/null
  cp -r ~/.config/hypr "$dest/" 2>/dev/null
  cp -r ~/.config/waybar "$dest/" 2>/dev/null

  echo "✅ Config backup skapad:"
  echo "$dest"
}

# Systemkoll
syscheck() {
  clear
  echo " SYSTEM"
  echo "----------------"
  fastfetch 2>/dev/null || uname -a

  echo ""
  echo "󰍛 MINNE"
  free -h

  echo ""
  echo " DISK"
  df -h / /home 2>/dev/null

  echo ""
  echo "󰓅 TOP PROCESSER"
  ps -eo pid,comm,%mem,%cpu --sort=-%cpu | head
}

# Rensa cache
cleanjunk() {
  echo "🧹 Rensar cache..."

  sudo pacman -Sc
  journalctl --vacuum-time=7d
  rm -rf ~/.cache/thumbnails/* 2>/dev/null

  echo "✅ Klart."
}

# Snabbt skapa Next.js-komponent
component() {
  if [ -z "$1" ]; then
    echo "❌ Användning: component Namn"
    return 1
  fi

  mkdir -p components
  cat > "components/$1.tsx" <<EOF
export function $1() {
  return (
    <div>
      $1
    </div>
  )
}
EOF

  echo "✅ Skapade components/$1.tsx"
}

# Visa lokal IP
myip() {
  ip -4 addr show | grep -oP '(?<=inet\s)\d+(\.\d+){3}' | grep -v '127.0.0.1'
}

# Starta Next.js på LAN
devlan() {
  echo "🌐 Startar dev-server på LAN..."
  echo "Din IP:"
  myip
  echo ""

  npm run dev -- --hostname 0.0.0.0
}

# Nätverkskoll
netcheck() {
  echo "🌍 Ping Cloudflare:"
  ping -c 4 1.1.1.1

  echo ""
  echo "🔎 DNS-test:"
  ping -c 4 google.com
}

# Sök text i projekt
search() {
  if command -v rg >/dev/null; then
    rg "$1"
  else
    grep -R "$1" .
  fi
}
