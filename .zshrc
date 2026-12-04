# Starship prompt
eval "$(starship init zsh)"

# Plugins
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Aliases
alias ls='ls --color=auto'
alias ll='ls -lah'
alias vim='nvim'

# Environment variables
export EDITOR=nvim
export VISUAL=nvim
export BROWSER=firefox

typeset -U path PATH  # no duplicate entries
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
