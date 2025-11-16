#!/bin/bash

# This script configures a macOS system to operate as a persistent server.
# It disables all sleep modes, prevents idle logout, disables Wi-Fi power saving,
# and enables wake-on-network access.

echo "Applying macOS server persistence configuration..."

# ---------- 1. Disable all system sleep ----------
echo "Disabling system, display, and disk sleep..."
sudo systemsetup -setcomputersleep Never
sudo systemsetup -setdisplaysleep Never
sudo systemsetup -setharddisksleep Never

# ---------- 2. Disable hidden idle auto-logout ----------
echo "Disabling auto logout..."
sudo defaults write /Library/Preferences/com.apple.autologout AutoLogOutDelay -int 0

# ---------- 3. Configure pmset for server behavior ----------
echo "Updating pmset configuration..."
sudo pmset -a sleep 0
sudo pmset -a disksleep 0
sudo pmset -a displaysleep 0
sudo pmset -a womp 1              # Wake on LAN
sudo pmset -a powernap 0          # Disable Power Nap
sudo pmset -a networkoversleep 0  # Keep Wi-Fi stable when idle

# ---------- 4. Turn off screensaver ----------
echo "Disabling screensaver..."
defaults -currentHost write com.apple.screensaver idleTime 0

# ---------- 5. Display the resulting configuration ----------
echo "Final configuration:"
echo "---------------------------------------"
echo "systemsetup settings:"
systemsetup -getcomputersleep
systemsetup -getdisplaysleep
systemsetup -getharddisksleep
echo "---------------------------------------"
echo "pmset settings:"
pmset -g
echo "---------------------------------------"

echo "Configuration complete. A reboot is recommended."
