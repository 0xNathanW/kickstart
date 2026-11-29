# greetd and graphical boot
%post --erroronfail
set -eu

mkdir -p /etc/greetd

cat > /etc/greetd/config.toml <<'EOF'
[terminal]
vt = 1

[default_session]
command = "/usr/bin/noctalia-greeter-session"
user = "greetd"
EOF

chmod 0644 /etc/greetd/config.toml

systemctl enable greetd.service
systemctl set-default graphical.target
%end
