#!/bin/bash
# Setup script for Arch Hyprland on MacBook Pro 9,2 (13" mid-2012)
# Runs after archinstall with the standard `linux` kernel.
# Target hardware: Intel HD 4000, BCM4331 WiFi, Cirrus CS4206 audio, Apple SMC

set -e

echo "=== Full system sync first (prevents libalpm soname mismatches) ==="
sudo pacman -Syu --noconfirm

echo ""
echo "=== Bootstrap yay (if not present) ==="
if ! command -v yay &>/dev/null; then
  sudo pacman -S --needed --noconfirm base-devel git
  tmp=$(mktemp -d)
  git clone https://aur.archlinux.org/yay-bin.git "$tmp/yay-bin"
  (cd "$tmp/yay-bin" && makepkg -si --noconfirm)
fi

echo ""
echo "=== Installing packages (yay handles repo + AUR transparently) ==="
# yay falls back to pacman for repo packages; no risk of 'target not found'
# killing the script if something's AUR-only.
yay -S --needed --noconfirm \
  acpid \
  blueman \
  bluez \
  bluez-utils \
  brightnessctl \
  broadcom-wl-dkms \
  clang \
  cliphist \
  cmake \
  delve \
  dkms \
  docker \
  dunst \
  fastfetch \
  firefox \
  fzf \
  gdb \
  git \
  go \
  gopls \
  grim \
  hypridle \
  hyprland \
  hyprlock \
  hyprpaper \
  intel-media-driver \
  keyd \
  lib32-mesa \
  lldb \
  macchanger \
  mbpfan-git \
  mesa \
  nano \
  neovim-git \
  networkmanager \
  nm-connection-editor \
  nodejs \
  noto-fonts \
  noto-fonts-emoji \
  npm \
  openssh \
  pamixer \
  pavucontrol \
  pipewire \
  pipewire-pulse \
  playerctl \
  polkit-gnome \
  polkit-kde-agent \
  python-pip \
  python-pipx \
  qt5-wayland \
  qt6-wayland \
  ripgrep \
  rofi \
  rustup \
  sddm \
  slurp \
  sudo \
  swaync \
  tailscale \
  thermald \
  thunar \
  tlp \
  tlp-rdw \
  tokyonight-gtk-theme-git \
  ttf-0xproto-nerd \
  ttf-jetbrains-mono-nerd \
  oh-my-posh-bin \
  unzip \
  uv \
  waybar \
  wezterm-nightly-bin \
  wireplumber \
  wl-clipboard \
  wlogout \
  woff2-font-awesome \
  xdg-desktop-portal-gtk \
  xdg-desktop-portal-hyprland \
  zen-browser-bin \
  zip \
  zsh

echo ""
echo "=== MBP 9,2 kernel module config ==="
sudo tee /etc/modprobe.d/hid_apple.conf >/dev/null <<'EOF'
# MacBook Pro 9,2: F-keys act as F1-F12 by default; Fn toggles media keys
options hid_apple fnmode=2
options hid_apple iso_layout=0
options hid_apple swap_opt_cmd=0
EOF

sudo tee /etc/modprobe.d/broadcom-wl.conf >/dev/null <<'EOF'
# BCM4331: force broadcom-wl, blacklist conflicting in-tree drivers
blacklist b43
blacklist bcma
blacklist ssb
blacklist brcmsmac
blacklist brcmfmac
EOF

echo ""
echo "=== Regenerating initramfs ==="
sudo mkinitcpio -P

echo ""
echo "=== Enabling systemd services ==="
sudo systemctl enable \
  NetworkManager \
  sddm \
  bluetooth \
  tlp \
  mbpfan \
  thermald \
  acpid \
  tailscaled \
  docker \
  sshd

echo ""
echo "=== Installing oh-my-zsh + plugins ==="
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  git clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions" ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions \
    "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
fi
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting" ]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting \
    "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"
fi

echo ""
echo "=== Restoring configs ==="
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p ~/.config
cp -r "$SCRIPT_DIR/configs/." ~/.config/
cp -r "$SCRIPT_DIR/dotfiles/." ~/

echo ""
echo "=== Setting zsh as default shell ==="
chsh -s /bin/zsh

echo ""
echo "=== Initializing rustup toolchain ==="
rustup default stable || echo "(rustup: set up manually later if this failed)"

echo ""
echo "=== Done. Drop a wallpaper at ~/.config/wallpaper.jpg, then reboot. ==="
echo "Post-reboot TODO: log out/in for zsh + docker group to take effect."
