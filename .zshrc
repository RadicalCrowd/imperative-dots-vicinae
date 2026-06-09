##### PATH (must be first)
export PATH="$HOME/.local/bin:$PATH"

##### Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""

plugins=(
  git
  zsh-autosuggestions
  history-substring-search
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

##### Keybindings that matter

# History substring search (Up / Down)
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# Word navigation (Ctrl+Left / Ctrl+Right)
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# Word deletion
bindkey '^[^?' backward-kill-word
bindkey '^[d' kill-word

# Accept autosuggestion with Ctrl+Space
bindkey '^ ' autosuggest-accept

##### zoxide (replace cd)
eval "$(zoxide init zsh)"
alias cd='z'

##### fzf (non-conflicting, intentional bindings)

# Ensure fzf defaults are sane
export FZF_DEFAULT_OPTS="
--height=40%
--layout=reverse
--border
--cycle
--preview-window=right:60%
"

# Ctrl+T → fuzzy file picker → insert path
bindkey '^T' fzf-file-widget

# Ctrl+R → fuzzy history search (fzf replaces default)
bindkey '^R' fzf-history-widget

# Alt+C → fuzzy directory jump (works with zoxide paths too)
bindkey '^[c' fzf-cd-widget

##### Starship (robbyrussell-like)
eval "$(starship init zsh)"

# Run fastfetch once when a terminal (interactive shell) starts
if [[ $- == *i* ]]; then
  if [[ -z "$FASTFETCH_RAN" ]]; then
    export FASTFETCH_RAN=1
    if command -v fastfetch >/dev/null 2>&1; then
      fastfetch
    fi
  fi
fi


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# Dynamic System Paths
export WALLPAPER_DIR="/home/akif/Pictures/Wallpapers"
export SCRIPT_DIR="/home/akif/.config/hypr/scripts"
