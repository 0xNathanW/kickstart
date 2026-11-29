# Dotfiles helper
%post --erroronfail
set -eu

mkdir -p /usr/local/bin
cat > /usr/local/bin/setup-dotfiles <<'EOF'
#!/bin/sh
set -eu

dest="$HOME/dotfiles"
if [ -e "$dest/.git" ]; then
    printf '%s\n' 'Dotfiles already exist.'
    exit 0
fi

if [ "$(id -u)" -eq 0 ]; then
    printf '%s\n' 'Run setup-dotfiles as user, not root.' >&2
    exit 1
fi

git clone --branch fresh -- https://github.com/0xNathanW/dotfiles.git "$dest"

cd "$dest"
# Adopt conflicting files, then save them in Git and put the branch defaults in use.
stow --adopt --target="$HOME" */
git -c user.name=setup-dotfiles -c user.email=setup-dotfiles@localhost stash push -m 'Original dotfiles'
EOF

chmod 0755 /usr/local/bin/setup-dotfiles
%end
