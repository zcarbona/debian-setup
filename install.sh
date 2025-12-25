#!/bin/bash

set -e

echo "==============================="
echo " Debian dwm Full Setup Script "
echo "==============================="

# 1. Update system
echo "[+] Updating system..."
sudo apt update

# 2. Xorg + xinit
echo "[+] Installing Xorg & xinit..."
sudo apt install -y \
xorg \
xinit \
x11-xserver-utils \
xserver-xorg-input-all \
xserver-xorg-video-all

# 3. Build tools + dwm deps
echo "[+] Installing build tools & dwm dependencies..."
sudo apt install -y \
build-essential \
git \
libx11-dev \
libxinerama-dev \
libxft-dev

# 4. Terminal + launcher
echo "[+] Installing Alacritty & Rofi..."
sudo apt install -y \
alacritty \
rofi

# 5. Fonts
echo "[+] Installing fonts..."
sudo apt install -y \
fonts-jetbrains-mono \
fonts-firacode \
fonts-noto-color-emoji \
fonts-dejavu \
fonts-liberation \
fonts-terminus \
fonts-ubuntu \
fonts-font-awesome \
fonts-material-design-icons-iconfont

fc-cache -fv

# 6. Audio, brightness, clipboard
echo "[+] Installing system utilities..."
sudo apt install -y \
pulseaudio \
pavucontrol \
brightnessctl \
xclip \
playerctl

# 7. Compositor + wallpaper
echo "[+] Installing picom & feh..."
sudo apt install -y \
picom \
feh

# 8. Bars
echo "[+] Installing polybar..."
sudo apt install -y polybar lemonbar

# 9. Install dwm
echo "[+] Installing dwm..."
if [ ! -d "$HOME/dwm" ]; then
    git clone https://git.suckless.org/dwm "$HOME/dwm"
fi
cd "$HOME/dwm"
sudo make clean install

# 10. Install slstatus
echo "[+] Installing slstatus..."
if [ ! -d "$HOME/slstatus" ]; then
    git clone https://git.suckless.org/slstatus "$HOME/slstatus"
fi
cd "$HOME/slstatus"
sudo make clean install

# 11. Create .xinitrc
echo "[+] Creating ~/.xinitrc..."
cat > "$HOME/.xinitrc" << 'EOF'
#!/bin/sh

# wallpaper
feh --bg-scale ~/Pictures/wallpaper.jpg &

# compositor
picom &

# bar (choose one)
slstatus &
# polybar example:
# polybar example &

exec dwm
EOF

chmod +x "$HOME/.xinitrc"

echo "==============================="
echo " ✔ Setup complete!"
echo " ✔ Switch to TTY and run: startx"
echo "==============================="
