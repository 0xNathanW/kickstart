# Niri and Noctalia desktop defaults
%post --erroronfail
set -eu

# Open folders with Luciole by default in Niri.
mkdir -p /etc/xdg

cat > /etc/xdg/niri-mimeapps.list <<'EOF'
[Default Applications]
inode/directory=dev.noctalia.luciole.desktop;
EOF

chmod 0644 /etc/xdg/niri-mimeapps.list
%end
