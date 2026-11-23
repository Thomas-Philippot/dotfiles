# Oh My Zsh bootstrap. Everything else lives in ~/.config/zsh/config.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(
  git
  fast-syntax-highlighting
  zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

source ~/.config/zsh/config
