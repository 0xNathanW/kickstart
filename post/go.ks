# Install the Go language server for the user account.
%post --log=/var/log/go-setup.log
if ! runuser -u nathan -- /bin/sh -c '
    cd "$HOME" && GOBIN="$HOME/.local/bin" exec /usr/bin/go install golang.org/x/tools/gopls@latest
'; then
    printf '%s\n' 'Go language server setup failed.'
fi
%end
