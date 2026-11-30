# Fedora 45 Kickstart

Build an ISO image with the declared Kickstart configuration.

Requires `mkkiso` to build the ISO image:

```bash
sudo dnf install lorax-mkksiso
```

Use the **Fedora 45 Everything netinstall ISO** as a base.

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
