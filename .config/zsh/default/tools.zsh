# Tool init
if [[ "$CLAUDECODE" != "1" ]] && command -v zoxide &> /dev/null; then
  eval "$(zoxide init --cmd cd zsh)"
fi

if [[ -x ~/.local/bin/mise ]]; then
  eval "$(~/.local/bin/mise activate zsh --shims)"
fi

if command -v fzf &> /dev/null; then
  source ~/.config/fzf/themes/noctalia.sh
fi
