# Runs as lars in the Ubuntu distro, after the apt packages. Safe to run
# again: each step checks first.
set -eu

# zsh-autocomplete isn't packaged for Ubuntu, so clone it.
autocomplete=~/.local/share/zsh-autocomplete
[ -d "$autocomplete" ] ||
    git clone --depth 1 https://github.com/marlonrichert/zsh-autocomplete.git "$autocomplete"

# Ubuntu's /etc/zsh/zshrc runs compinit itself; zsh-autocomplete needs to be
# the one that does.
echo 'skip_global_compinit=1' > ~/.zshenv

# ~/.zshrc is rewritten on every run, so edit the shell config here.
cat > ~/.zshrc <<'EOF'
# Must come before anything else that touches completion.
source ~/.local/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh

# zsh keeps no history unless told where and how much.
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt share_history hist_ignore_dups

# Case-insensitive completion.
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Rust's cargo and rustup, when installed.
[ -f ~/.cargo/env ] && source ~/.cargo/env

# Run Windows programs without typing .exe
command_not_found_handler() {
  if (( $+commands[$1.exe] )); then
    "$1.exe" "${@:2}"
  else
    print -u2 "zsh: command not found: $1"
    return 127
  fi
}

alias c='clear'
alias ls='eza -l --icons --no-user --no-time --no-filesize --no-permissions'
alias lg='eza'
alias ..='cd ..'

eval "$(starship init zsh)"
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# zoxide defines `cd` (and `cdi`), with completion. It must come last.
eval "$(zoxide init zsh --cmd cd)"
EOF
