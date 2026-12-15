# Enable Powerlevel10k instant prompt (must stay near top)
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# PATH
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

# Default editor for git commit messages, sudoedit, crontab -e, yazi, ...
export EDITOR=nvim
export VISUAL=nvim

# Oh My Zsh (installed by install.sh in ~/.oh-my-zsh)
# Loaded before everything below so our settings override its defaults.
# The prompt theme is Powerlevel10k from the system package (bottom of file),
# so ZSH_THEME stays empty. OMZ also runs compinit, so we don't call it again.
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
zstyle ':omz:update' mode reminder   # remind to run `omz update`, never auto-update
plugins=(
  git                 # git aliases: gst, gco, gaa, gcmsg, glog ... (`alias | grep git`)
  sudo                # press Esc twice to prefix the current/previous command with sudo
  extract             # `extract <archive>` for any archive format
  colored-man-pages   # colored man pages
  docker              # docker completion
  docker-compose      # docker compose completion and aliases
)
[[ -f "$ZSH/oh-my-zsh.sh" ]] && source "$ZSH/oh-my-zsh.sh"

# History
# EXTENDED_HISTORY stores a timestamp and duration for every command:
# `history -i` (ISO dates) or `history -E` shows when you ran what, handy to
# rebuild what you did during a CTF / pentest session.
# A command starting with a space is not saved (HIST_IGNORE_SPACE).
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY EXTENDED_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS

# Completion system (compinit is run by Oh My Zsh; fall back if it is missing)
[[ -f "$ZSH/oh-my-zsh.sh" ]] || { autoload -Uz compinit && compinit; }
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
setopt nocaseglob   # case-insensitive globbing (*.JPG matches *.jpg)

# Colors for ls / grep / diff (populates LS_COLORS and enables --color=auto)
eval "$(dircolors -b)"
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias diff='diff --color=auto'

# Git / Docker TUIs
alias lg='lazygit'
command -v lazydocker >/dev/null && alias lzd='lazydocker'

# fzf (package fzf): Ctrl+R fuzzy history search, Ctrl+T insert a file path,
# Alt+C cd into a subdirectory. `**<Tab>` fuzzy-completes paths and args.
command -v fzf >/dev/null && source <(fzf --zsh)

# zoxide (package zoxide): `z <part of a path>` jumps to the best match among
# directories you visited, `zi` picks one interactively with fzf.
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# Arrow-key history search (matches on already-typed prefix)
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

# Plugins
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#005500'

# Syntax highlighting (must stay last)
[[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

if (( ${+ZSH_HIGHLIGHT_STYLES} )); then   # only if the plugin is installed
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#FF5555,bold'
ZSH_HIGHLIGHT_STYLES[command]='fg=#39FF14,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#00FFAA,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#00FFAA,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=#00FFAA,bold'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#FFDD00,bold'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#CCAA00'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#CCAA00'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#CCAA00'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#005500'
ZSH_HIGHLIGHT_STYLES[path]='fg=#00FF41,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#00DDBB'
fi

# Powerlevel10k theme
source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

