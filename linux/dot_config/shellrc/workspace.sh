ws-reload() {
  chezmoi verify || chezmoi apply
  cd "$HOME"
  exec "$SHELL" -il
  # NOTE: This does not unset exported variables (reopen terminal instead)
}

ws-jump() {
  local dir
  dir="$(fzf --walker="dir,hidden" --walker-root="$HOME" --filter="$*" | head -n 1)"
  [[ -n "$dir" ]] && cd "$dir"
}

ws-source() {
  [[ -f ./env.sh ]] && source ./env.sh
}

ws-load() {
  ws-jump "$1" || return 0
  ws-source && echo "Loaded 'env.sh'"
}

if [[ -n "$ZSH_VERSION" ]]; then
  compdef _directories ws-jump
  compdef _directories ws-load
fi
