# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Load zsh options, keybindings, and completion
[[ -f /usr/share/omarchy-zsh/shell/zoptions ]] && source /usr/share/omarchy-zsh/shell/zoptions

# Load shared shell configuration (aliases, functions, environment, tool init)
[[ -f /usr/share/omarchy-zsh/shell/all ]] && source /usr/share/omarchy-zsh/shell/all

export VISUAL=nvim

[[ -r "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

# Android SDK
export ANDROID_HOME="$HOME/Android/Sdk"
export PATH="$PATH:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator"

alias ta='tmux a'
alias tks='tmux kill-server'
alias lg='lazygit'
alias gac='git add . && git commit -m'
alias gpm='git push -u origin main'
alias vdl='yt-dlp -N 8'

export PATH="$HOME/.local/bin:$PATH"
[[ -r "$HOME/.config/vite-plus/env" ]] && . "$HOME/.config/vite-plus/env"
