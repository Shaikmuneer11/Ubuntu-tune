#!/bin/bash
# Ubuntu Cleanup & Battery Optimization Script
# Author: Shaik Muneer

set -e

echo "🔋 Starting Ubuntu cleanup and optimization..."

# --- Update system ---
sudo apt update && sudo apt upgrade -y

# --- Remove Snap (optional, comment this if you use snap) ---
echo "⚡ Removing Snap..."
sudo apt purge -y snapd
rm -rf ~/snap

# --- Remove preinstalled apps ---
echo "🗑 Removing unwanted apps..."
sudo apt purge -y thunderbird libreoffice* cheese rhythmbox totem aisleriot gnome-mines gnome-sudoku

# --- Clean old packages ---
echo "🧹 Cleaning system..."
sudo apt autoremove --purge -y
sudo apt clean

# --- Disable Tracker (file indexing) ---
echo "🚫 Disabling Tracker services..."
systemctl --user mask tracker-miner-fs || true
systemctl --user mask tracker-miner-apps || true
systemctl --user mask tracker-store || true

# --- Install battery optimization tools ---
echo "🔋 Installing TLP, Powertop, Auto-CPUfreq..."
sudo apt install -y tlp tlp-rdw powertop auto-cpufreq

# Enable services
sudo systemctl enable tlp --now
sudo auto-cpufreq --install || true

# --- Install GNOME Tweaks ---
echo "⚙ Installing GNOME Tweaks..."
sudo apt install -y gnome-tweaks

# --- Switch Firefox to APT version ---
echo "🌍 Installing Firefox (APT version)..."
sudo add-apt-repository -y ppa:mozillateam/ppa
sudo apt install -y firefox

# --- Enable Flatpak ---
echo "📦 Installing Flatpak..."
sudo apt install -y flatpak gnome-software-plugin-flatpak

echo "✅ Done! Please reboot for changes to take effect."
