#!/bin/bash

sudo cp /home/nmjohnso/ConfFiles/Themes/Sasuke/sasuke /usr/share/backgrounds/sasuke
rm -rf /home/nmjohnso/.config/nvim

ln -sf /home/nmjohnso/ConfFiles/Themes/Sasuke/hyprland.lua /home/nmjohnso/.config/hypr/hyprland.lua
ln -sf /home/nmjohnso/ConfFiles/Themes/Sasuke/hyprpaper.conf /home/nmjohnso/.config/hypr/hyprpaper.conf
ln -sfn /home/nmjohnso/ConfFiles/Themes/Sasuke/waybar /home/nmjohnso/.config/waybar
ln -sfn /home/nmjohnso/ConfFiles/Themes/Sasuke/walker /home/nmjohnso/.config/walker
ln -sfn /home/nmjohnso/ConfFiles/Themes/Sasuke/nvim /home/nmjohnso/.config/nvim
ln -sf /home/nmjohnso/ConfFiles/Themes/Sasuke/hyprlock.conf /home/nmjohnso/.config/hypr/hyprlock.conf
ln -sfn /home/nmjohnso/ConfFiles/Themes/Sasuke/ghostty /home/nmjohnso/.config/ghostty
sudo cp -f /home/nmjohnso/ConfFiles/Themes/Sasuke/etc-plasmalogin.conf.mount /etc/systemd/system/etc-plasmalogin.conf.mount
sudo cp -f /home/nmjohnso/ConfFiles/Themes/Sasuke/plasmalogin.conf /etc/plasmalogin.conf

killall -SIGUSR2 waybar
killall hyprpaper; setsid -f hyprpaper >/dev/null 2>&1
