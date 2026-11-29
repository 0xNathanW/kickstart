# Apply dotfiles during installation as the normal user.
%post --log=/var/log/dotfiles-setup.log
if ! runuser -u nathan -- env GIT_TERMINAL_PROMPT=0 /bin/sh -s <<'EOF'
    set -eu

    dest="$HOME/dotfiles"
    git clone --branch fresh -- https://github.com/0xNathanW/dotfiles.git "$dest"
    cd "$dest"
    # Adopt conflicting files, then save them in Git and put the branch defaults in use.
    stow --adopt --no-folding --target="$HOME" */
    git -c user.name=setup-dotfiles -c user.email=setup-dotfiles@localhost stash push -m 'Original dotfiles'

EOF
then
    printf '%s\n' 'Dotfiles setup failed. See README.md for manual setup.'
fi
%end
