# Use Pi's upstream installer as the normal user, without a terminal.
%post --log=/var/log/pi-setup.log
if ! runuser -u nathan -- setsid --wait /bin/bash -o pipefail -c '
    cd "$HOME" || exit 1
    export PATH="$HOME/.local/bin:/usr/bin:/bin"
    curl -fsSL https://pi.dev/install.sh | sh
'; then
    printf '%s\n' 'Pi setup failed.'
fi
%end
