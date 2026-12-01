# Personal nvim config

Just my personal nvim config based off [minimax](https://nvim-mini.org/MiniMax/), a config
built around nvim-mini.

Requires nvim 0.12.6 or later

## Install

### System Packagees

```bash
sudo apt update
sudo apt install -y git curl tar unzip build-essential ripgrep fd-find pipx
pipx ensurepath
```

### Install nvim 0.12.6

### On a Raspi 4: Get a pre-built nvim binary (or install however you want)

```bash
cd /tmp
curl -LO https://github.com/neovim/neovim/releases/download/v0.12.6/nvim-linux-arm64.tar.gz
sudo rm -rf /opt/nvim-linux-arm64
sudo tar -C /opt -xzf nvim-linux-arm64.tar.gz
sudo ln -sf /opt/nvim-linux-arm64/bin/nvim /usr/local/bin/nvim
```


### tree-sitter CLI


```bash
cd /tmp
curl -LO https://github.com/tree-sitter/tree-sitter/releases/latest/download/tree-sitter-linux-arm64.gz
gunzip tree-sitter-linux-arm64.gz
mkdir -p ~/.local/bin
mv tree-sitter-linux-arm64 ~/.local/bin/tree-sitter
chmod +x ~/.local/bin/tree-sitter
tree-sitter --version
```

### Python tools

```bash
pipx install basedpyright     # ships its own Node, nothing else needed
pipx install ruff
pipx install pytest
```


## Optional Keyboard layout switch on Raspi


**1. Edit the keyboard config**

```
sudo nano /etc/default/keyboard
```

Change these lines:

```
XKBLAYOUT="de,us"
XKBVARIANT=","
XKBOPTIONS="grp:alt_shift_toggle"
```

Then reboot, or apply it to the console right away with `sudo setupcon`. After that, **Alt+Shift** switches between DE and US.

Other switch keys you can use instead of `grp:alt_shift_toggle`:
- `grp:win_space_toggle` for Super+Space
- `grp:ctrl_shift_toggle` for Ctrl+Shift
- `grp:caps_toggle` for Caps Lock

**2. If the desktop ignores it** (newer Raspberry Pi OS uses the Wayland desktop *labwc*), set it there as well:

```
mkdir -p ~/.config/labwc
nano ~/.config/labwc/environment
```

Add:

```
XKB_DEFAULT_LAYOUT=de,us
XKB_DEFAULT_OPTIONS=grp:alt_shift_toggle
```

Log out and back in for this to take effect.

**On an older Pi with the X11 desktop**, you can also switch on the fly from a terminal for a quick test:

```
setxkbmap -layout de,us -option grp:alt_shift_toggle
```

**Easier but less flexible:** `sudo raspi-config` → *Localisation Options* → *Keyboard*, or the Raspberry Pi Configuration app on the desktop, sets a single layout. Use it if you just want to swap from one layout to the other permanently.
