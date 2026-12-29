# ~/.zshrc

eval "$(starship init zsh)"

autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' verbose yes
# ── Environment ─────────────────────────────────

export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export LESS="-R"

export XDG_CONFIG_HOME="$HOME/.config"
export HISTFILE="$HOME/.zsh_history"

# ── History ─────────────────────────────────────

HISTSIZE=50000
SAVEHIST=50000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_IGNORE_SPACE
setopt INC_APPEND_HISTORY
setopt EXTENDED_HISTORY

# ── Navigation ──────────────────────────────────

setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT

# ── Keybindings ─────────────────────────────────

bindkey -e

# History search with arrow keys
autoload -Uz up-line-or-beginning-search
autoload -Uz down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

# Ctrl + Left / Right: move by word
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# ── Aliases ─────────────────────────────────────

alias ls='eza --icons=auto'
alias ll='eza -lah --icons=auto --group-directories-first'
alias la='eza -a --icons=auto'
alias lt='eza --tree --level=2 --icons=auto'
alias ltree='eza --tree --icons=auto'

alias man='batman'
alias cat='bat -p --paging=never'
alias less='bat'

alias grep='rg'
alias find='fd'

alias c='clear'
alias q='exit'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'


alias rebuild='sudo nixos-rebuild switch'
alias rebuild-test='sudo nixos-rebuild test'
alias nixclean='sudo nix-collect-garbage -d'

# Git aliases
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -15'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'

# Rust
export CARGO_HOME="$HOME/.cargo"

# Go workspace
export GOPATH="/opt/golang"

# Development PATH
export PATH="$CARGO_HOME/bin:$GOPATH/bin:$PATH"

# ── Useful functions ────────────────────────────

mkcd() {
    mkdir -p "$1" && cd "$1"
}

extract() {
    if [[ -f "$1" ]]; then
        case "$1" in
            *.tar.gz|*.tgz) tar -xzf "$1" ;;
            *.tar.xz)       tar -xJf "$1" ;;
            *.tar.bz2)      tar -xjf "$1" ;;
            *.tar)          tar -xf "$1" ;;
            *.zip)          unzip "$1" ;;
            *.gz)           gunzip "$1" ;;
            *.bz2)          bunzip2 "$1" ;;
            *) echo "Unsupported archive: $1" ;;
        esac
    else
        echo "File not found: $1"
        return 1
    fi
}

# ── FZF ─────────────────────────────────────────

if command -v fzf >/dev/null 2>&1; then
    source "$(fzf --zsh)"
fi

export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_DEFAULT_OPTS="
  --height 40%
  --layout=reverse
  --border=rounded
  --info=inline
  --prompt='❯ '
"

# ── Zoxide ───────────────────────────────────────

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

# ── Git prompt ──────────────────────────────────

git_prompt_info() {
    local branch
    branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null) ||
        branch=$(git rev-parse --short HEAD 2>/dev/null) ||
        return

    echo " %F{#475258}on%f %F{#d699b6} ${branch}%f"
}

# Bat theme
export BAT_THEME="ansi"

# # Carapace completions
export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'


# Syntax Highligting
ZSH_HIGHLIGHT_STYLES[command]='fg=#a7c080'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#a7c080'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#a7c080'
ZSH_HIGHLIGHT_STYLES[function]='fg=#a7c080'

# Arguments
ZSH_HIGHLIGHT_STYLES[path]='fg=#d3c6aa'
ZSH_HIGHLIGHT_STYLES[default]='fg=#d3c6aa'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#e67e80,bold'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#d699b6'

# Flags - yellow
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#dbbc7f'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#dbbc7f'

# Strings
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#a7c080'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#a7c080'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#a7c080'

# Operators
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#d699b6'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#7fbbb3'
