#!/usr/bin/env bash
# installer.sh - Install appimage-manager tools to the system
# Part of appimage-manager — https://github.com/naufalalamsyah453/appimage-manager

set -euo pipefail

REPO="https://github.com/naufalalamsyah453/appimage-manager"
RAW="https://raw.githubusercontent.com/naufalalamsyah453/appimage-manager/main"

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
CYAN='\033[0;36m'; BOLD='\033[1m'; RESET='\033[0m'

info()    { echo -e "${CYAN}[info]${RESET} $*"; }
success() { echo -e "${GREEN}[ok]${RESET}   $*"; }
warn()    { echo -e "${YELLOW}[warn]${RESET} $*"; }
error()   { echo -e "${RED}[error]${RESET} $*" >&2; exit 1; }

INSTALL_TO="${HOME}/.local/bin"

TOOLS=(install-appimage uninstall-appimage update-appimage)

banner() {
  echo -e "${BOLD}"
  echo "  ╔═══════════════════════════════════╗"
  echo "  ║      appimage-manager installer   ║"
  echo "  ╚═══════════════════════════════════╝"
  echo -e "${RESET}"
}

check_deps() {
  local missing=()
  for cmd in curl chmod mkdir; do
    command -v "$cmd" &>/dev/null || missing+=("$cmd")
  done
  [[ ${#missing[@]} -gt 0 ]] && error "Missing dependencies: ${missing[*]}"
}

download_tool() {
  local name="$1"
  local dest="${INSTALL_TO}/${name}"
  info "Downloading ${name}…"
  curl -fsSL "${RAW}/bin/${name}" -o "$dest"
  chmod +x "$dest"
  success "Installed → $dest"
}

uninstall() {
  info "Uninstalling appimage-manager tools…"
  for tool in "${TOOLS[@]}"; do
    local path="${INSTALL_TO}/${tool}"
    if [[ -f "$path" ]]; then
      rm -f "$path"
      success "Removed → $path"
    else
      warn "Not found: $path"
    fi
  done
  echo ""
  echo -e "${GREEN}${BOLD}✓ appimage-manager uninstalled.${RESET}"
}

usage() {
  cat <<EOF
${BOLD}appimage-manager installer${RESET}

${BOLD}Usage:${RESET}
  curl -fsSL ${RAW}/installer.sh | bash
  bash installer.sh [options]

${BOLD}Options:${RESET}
  --prefix <dir>    Install to this directory (default: ~/.local/bin)
  --uninstall       Remove installed tools
  -h, --help        Show this help

${BOLD}Source:${RESET} $REPO
EOF
}

# ── Parse Args ───────────────────────────────────────────────────────────────
DO_UNINSTALL=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)       usage; exit 0 ;;
    --uninstall)     DO_UNINSTALL=true; shift ;;
    --prefix)        INSTALL_TO="$2"; shift 2 ;;
    *)               error "Unknown argument: $1" ;;
  esac
done

banner
check_deps

if $DO_UNINSTALL; then
  uninstall
  exit 0
fi

mkdir -p "$INSTALL_TO"
info "Installing tools to ${BOLD}${INSTALL_TO}${RESET}"
echo ""

for tool in "${TOOLS[@]}"; do
  download_tool "$tool"
done

echo ""

# ── PATH check ────────────────────────────────────────────────────────────────
if [[ ":$PATH:" != *":${INSTALL_TO}:"* ]]; then
  warn "${INSTALL_TO} is not in your PATH."
  echo "  Add this to your ~/.bashrc or ~/.zshrc:"
  echo ""
  echo -e "    ${BOLD}export PATH=\"\$HOME/.local/bin:\$PATH\"${RESET}"
  echo ""
fi

echo -e "${GREEN}${BOLD}✓ appimage-manager installed successfully!${RESET}"
echo ""
echo "  Available commands:"
for tool in "${TOOLS[@]}"; do
  echo "    • $tool --help"
done
echo ""
echo "  Docs & source: $REPO"
