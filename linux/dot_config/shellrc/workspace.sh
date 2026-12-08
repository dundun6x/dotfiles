ws-reload() {
  chezmoi verify || chezmoi apply
  cd "$HOME"
  exec "$SHELL" -il
  # NOTE: This does not unset exported variables (reopen terminal instead)
}

ws-cd() {
  local dir="$1"
  [[ -n "$dir" ]] && cd "$dir"
}

ws-source() {
  [[ -f "$PWD/env.sh" ]] && source "$PWD/env.sh"
}

alias ws-eza='eza --all --long --header --time-style="+%Y-%m-%d %H:%M"'
alias ws-fzf='fzf --walker="dir,hidden"'

ws-jump() {
  ws-cd "$(ws-fzf --walker-root="$HOME" --query="$*" --height=10)"
}

ws-dive() {
  ws-cd "$(ws-fzf --walker-root="$PWD" --filter="$*" | head -n 1)"
}

ws-load() {
  ws-jump "$*" || return 1
  ws-source &&
    echo "Loaded 'env.sh'" ||
    echo "No 'env.sh' detacted"
}

ws-install() {
  ws-jump "$*" || return 1
  [[ -d "$PWD/stow" ]] && stow -d "$PWD" -t "$HOME/.local/bin" stow
}

ws-uninstall() {
  ws-jump "$*" || return 1
  [[ -d "$PWD/stow" ]] && stow -D -d "$PWD" -t "$HOME/.local/bin" stow
}

if [[ -n "$ZSH_VERSION" ]]; then
  compdef _directories ws-jump
  compdef _directories ws-dive
  compdef _directories ws-load
fi
