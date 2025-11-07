eval "$(/opt/homebrew/bin/brew shellenv)"
################################
# ALIASES 
################################

# NAVIGATION
alias work='cd /Users/sachinjogi/Repos'
alias ll='ls -lha'
alias lg='ls -lha| grep -i'

################################
# VIM KEY BINDINGS 
################################

# USE VIM
bindkey -v

# Map jk to escape
bindkey -M viins 'jk' vi-cmd-mode

################################
# PROMPT
################################
# Load vcs_info module for git branch info
autoload -Uz vcs_info
precmd() { vcs_info }

# Enable git in vcs_info
zstyle ':vcs_info:git:*' formats ' (%b)'
zstyle ':vcs_info:git:*' actionformats ' (%b|%a)'

# Custom prompt with git branch
setopt PROMPT_SUBST
PROMPT='%n@%m:%~${vcs_info_msg_0_}
$ '

