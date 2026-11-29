# Install the Rust toolchain for user account.
%post --log=/var/log/rust-setup.log
if ! runuser -u nathan -- /bin/sh -c '
    cd "$HOME" && exec /usr/bin/rustup-init -y --default-toolchain stable --profile minimal \
      --component rustfmt --component clippy --component rust-analyzer --component rust-src
'; then
    printf '%s\n' 'Rust setup failed.'
fi
%end
