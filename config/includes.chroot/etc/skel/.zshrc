HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY
setopt AUTO_CD

autoload -Uz compinit
compinit

[[ -r /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -r /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

alias ls='ls --color=auto'
alias ll='ls -lah'
alias grep='grep --color=auto'
alias vim='nvim'
alias cat='batcat'

export EDITOR=nvim
export VISUAL=nvim
PROMPT='%F{red}%n%f@%F{white}%m%f %F{red}%~%f %# '
