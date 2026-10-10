# 5.9
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY

autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

setopt AUTO_CD
setopt CORRECT
setopt PROMPT_SUBST

alias ll='ls -lah'
alias gs='git status'
alias gc='git commit'
alias gp='git push'
alias ..='cd ..'
alias ...='cd ../..'

export EDITOR="nvim"
export PATH="$HOME/.local/bin/$PATH"

autoload -Uz colors && colors

PROMPT='%F{cyan}%n%f@%F{green}%m%f %F{blue}%~%f %# '

eval "$(starship init zsh)"

# Unity CLI
case ":${PATH}:" in *:"$HOME/.local/bin":*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
