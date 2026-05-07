# Completion configuration
# Enhanced completion with menu selection

# Initialize the completion system
autoload -Uz compinit

# Cache completion if nothing changed - faster startup time
typeset -i updated_at=$(date +'%j' -r ~/.zcompdump 2>/dev/null || stat -f '%Sm' -t '%j' ~/.zcompdump 2>/dev/null)
if [[ $(date +'%j') != "$updated_at" ]]; then
    compinit -i
else
    compinit -C -i
fi

# Enhanced form of menu selection
zmodload -i zsh/complist

# Menu selection style
zstyle ':completion:*' menu select

# Use LS_COLORS for completion colors
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# Case-insensitive matching
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Show special directories (like ../)
zstyle ':completion:*' special-dirs true

# Group completions by category
zstyle ':completion:*' group-name ''

# Verbose completion descriptions
zstyle ':completion:*' verbose yes

# Format for completion descriptions
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:messages' format '%F{purple}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{red}-- no matches found --%f'

# PID completion with process names
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

# SSH/SCP completion with known hosts
zstyle ':completion:*:(ssh|scp):*' hosts off
zstyle ':completion:*:(ssh|scp):*:hosts' hosts ${${${${(f)"$(<~/.ssh/known_hosts)"}:#[\[]*}%%\ *}%%,*}
