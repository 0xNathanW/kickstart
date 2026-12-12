# Fedora 45 Kickstart

Builds an ISO image with the declared Kickstart configuration.

This includes my personal programs and configurations I like on a new machine.

- Umbriel + Noctalia
- Essential programs
- CLI tools
- Setups for Rust, Go + Python
- Manoveur dotfiles into place and stow

Requires `mkksiso` to build the ISO image:

```bash
sudo dnf install lorax-mkksiso
```

Use the **Fedora 45 Everything netinstall ISO** as a base.

Note: this is currently limited to x86_64 for both the host and the target.

## Usage

Some post-scripts are run as user, so you will want to replace `nathan` with whatever your user is:

```bash
sed -i 's/nathan/<USER>/' ks.cfg
```

Use mkkiso to apply the kickstart to the ISO:

```bash
mkksiso --ks ks.cfg /PATH/TO/ISO /PATH/TO/NEW-ISO
```

Then flash and boot.
