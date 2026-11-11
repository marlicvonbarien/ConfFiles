#!/bin/bash

sudo cp /home/nmjohnso/ConfFiles/Themes/Ronin/Ronin1.jpg /usr/share/backgrounds/Ronin1.jpg
rm -rf /home/nmjohnso/.config/nvim

ln -sf /home/nmjohnso/ConfFiles/Themes/Ronin/hyprland.lua /home/nmjohnso/.config/hypr/hyprland.lua
ln -sf /home/nmjohnso/ConfFiles/Themes/Ronin/hyprpaper.conf /home/nmjohnso/.config/hypr/hyprpaper.conf
ln -sfn /home/nmjohnso/ConfFiles/Themes/Ronin/waybar /home/nmjohnso/.config/waybar
ln -sfn /home/nmjohnso/ConfFiles/Themes/Ronin/walker /home/nmjohnso/.config/walker
ln -sfn /home/nmjohnso/ConfFiles/Themes/Ronin/nvim /home/nmjohnso/.config/nvim
ln -sf /home/nmjohnso/ConfFiles/Themes/Ronin/hyprlock.conf /home/nmjohnso/.config/hypr/hyprlock.conf
ln -sfn /home/nmjohnso/ConfFiles/Themes/Ronin/ghostty /home/nmjohnso/.config/ghostty
sudo cp -f /home/nmjohnso/ConfFiles/Themes/Ronin/etc-plasmalogin.conf.mount /etc/systemd/system/etc-plasmalogin.conf.mount
sudo cp -f /home/nmjohnso/ConfFiles/Themes/Ronin/plasmalogin.conf /etc/plasmalogin.conf

killall -SIGUSR2 waybar
killall hyprpaper; setsid -f hyprpaper >/dev/null 2>&1
