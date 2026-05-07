# History configuration

# History file location
HISTFILE=~/.zsh_history

# History size
HISTSIZE=50000
SAVEHIST=50000

# History options
setopt EXTENDED_HISTORY       # Write timestamps to history
setopt HIST_EXPIRE_DUPS_FIRST # Delete duplicates first when HISTFILE size exceeds HISTSIZE
setopt HIST_IGNORE_DUPS       # Don't record duplicate entries
setopt HIST_IGNORE_SPACE      # Don't record commands starting with space
setopt HIST_REDUCE_BLANKS     # Remove superfluous blanks from history items
setopt HIST_SAVE_NO_DUPS      # Don't write duplicates to history file
setopt SHARE_HISTORY          # Share history between sessions

# History substring search key bindings (if plugin is loaded)
# bindkey '^[[A' history-substring-search-up
# bindkey '^[[B' history-substring-search-down

# Aliases for history
alias h='history'
alias hgrep='history | grep'
