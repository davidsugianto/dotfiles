# Key bindings configuration

# Use vi mode
bindkey -v

# Reduce delay when switching to normal mode
export KEYTIMEOUT=1

# Better searching in history
bindkey '^P' up-line-or-search
bindkey '^N' down-line-or-search

# Word movement
bindkey '^[[1;5D' backward-word   # Ctrl+Left
bindkey '^[[1;5C' forward-word    # Ctrl+Right
bindkey '\e[1;3D' backward-word   # Alt+Left
bindkey '\e[1;3C' forward-word    # Alt+Right

# Delete word
bindkey '^W' backward-kill-word
bindkey '\e\d' delete-word

# Beginning and end of line
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line
bindkey '^[[H' beginning-of-line  # Home key
bindkey '^[[F' end-of-line        # End key

# Backspace and delete
bindkey '^?' backward-delete-char
bindkey '^H' backward-delete-char
bindkey '^[[3~' delete-char       # Delete key

# Clear screen
bindkey '^L' clear-screen

# Edit command line in $EDITOR
autoload -z edit-command-line
zle -N edit-command-line
bindkey '^xe' edit-command-line
bindkey '^x^e' edit-command-line

# Undo
bindkey '^_' undo
bindkey '^X^_' redo
