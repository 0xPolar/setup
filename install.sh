#!/bin/bash
# Setup script for CachyOS Hyprland on MacBook Pro 9,2 (13" mid-2012)
# Adapted from drew's old Arch install (2026-04-17)
# Target hardware: Intel HD 4000, BCM4331 WiFi, Cirrus CS4206 audio, Apple SMC

set -e

echo "=== Switching to linux-cachyos kernel ==="
sudo pacman -S --needed linux-cachyos linux-cachyos-headers linux-firmware

echo ""
echo "=== Bootstrap paru (if not present) ==="
if ! command -v paru &>/dev/null; then
  sudo pacman -S --needed base-devel git
  tmp=$(mktemp -d)
  git clone https://aur.archlinux.org/paru-bin.git "$tmp/paru-bin"
  (cd "$tmp/paru-bin" && makepkg -si --noconfirm)
fi

echo ""
echo "=== Installing official repo packages ==="
sudo pacman -S --needed \
  brightnessctl \
  clang \
  cliphist \
  cmake \
  docker \
  dunst \
  fastfetch \
  firefox \
  fzf \
  git \
  grim \
  hypridle \
  hyprland \
  hyprlock \
  hyprpaper \
  keyd \
  kitty \
  nodejs \
  noto-fonts \
  noto-fonts-emoji \
  npm \
  pamixer \
  pipewire \
  pipewire-pulse \
  wireplumber \
  playerctl \
  polkit-gnome \
  polkit-kde-agent \
  ripgrep \
  rofi \
  rustup \
  sddm \
  slurp \
  sudo \
  tailscale \
  thunar \
  ttf-0xproto-nerd \
  ttf-jetbrains-mono-nerd \
  unzip \
  waybar \
  wl-clipboard \
  woff2-font-awesome \
  zip \
  zsh \
  broadcom-wl-dkms \
  dkms \
  mbpfan \
  tlp \
  tlp-rdw \
  thermald \
  acpid \
  macchanger \
  bluez \
  bluez-utils \
  blueman \
  pavucontrol \
  nm-connection-editor \
  networkmanager \
  openssh \
  intel-media-driver \
  mesa \
  lib32-mesa \
  qt5-wayland \
  qt6-wayland \
  xdg-desktop-portal-hyprland \
  xdg-desktop-portal-gtk \
  swaync \
  nano

echo ""
echo "=== Installing AUR packages (via paru) ==="
paru -S --needed \
  claude-desktop-appimage \
  ghostty-nightly-bin \
  neovim-git \
  tokyonight-gtk-theme-git \
  visual-studio-code-bin \
  wezterm-nightly-bin \
  wlogout \
  zen-browser-bin \
  mbpfan-git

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
echo "=== Restoring configs ==="
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p ~/.config
cp -r "$SCRIPT_DIR/configs/." ~/.config/
cp -r "$SCRIPT_DIR/dotfiles/." ~/

echo ""
echo "=== Setting zsh as default shell ==="
chsh -s /bin/zsh

echo ""
echo "=== Done. Drop a wallpaper at ~/.config/wallpaper.jpg, then reboot. ==="
