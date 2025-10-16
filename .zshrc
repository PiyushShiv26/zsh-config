# Enable Powerlevel10k instant prompt near the top
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Custom fuzzy cd function using fzf
fcd() {
  local dir
  dir=$(find ${1:-.} -type d -not -path '*/\.*' 2> /dev/null | fzf +m) && cd "$dir"
}

# Path to Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Theme setting
ZSH_THEME="powerlevel10k/powerlevel10k"

# Plugins to load (no commas, space separated)
plugins=(
  git
  zsh-syntax-highlighting
  zsh-autosuggestions
)

# Source Oh My Zsh core
source $ZSH/oh-my-zsh.sh

# Load Powerlevel10k config if exists
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Load fzf if installed
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Initialize Conda environment if used
__conda_setup="$('/opt/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup

# Additional PATH additions
export PATH=$PATH:/Applications/love.app/Contents/MacOS

# Aliases
alias vi="nvim"
alias vim="nvim"

# Node Version Manager (nvm) initialization
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

