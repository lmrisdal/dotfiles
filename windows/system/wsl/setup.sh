# Runs as lars in the Ubuntu distro, after the apt packages. Safe to run
# again: each step checks first.
set -eu

# Start the starship prompt and zoxide (the `z` command) in bash.
for line in 'eval "$(starship init bash)"' 'eval "$(zoxide init bash)"'; do
    grep -qxF "$line" ~/.bashrc || echo "$line" >> ~/.bashrc
done

# Aliases. ~/.bashrc loads ~/.bash_aliases; this file is rewritten on every
# run, so edit the aliases here.
cat > ~/.bash_aliases <<'EOF'
alias c='clear'
alias cd='z'
alias ls='eza -l --icons --no-user --no-time --no-filesize --no-permissions'
alias lg='eza'
alias ..='cd ..'
EOF
