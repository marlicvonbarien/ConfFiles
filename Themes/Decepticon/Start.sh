#!/bin/bash

sudo cp /home/nmjohnso/ConfFiles/Themes/Decepticon/decepticon.jpg /usr/share/backgrounds/decepticon.jpg

ln -sf /home/nmjohnso/ConfFiles/Themes/Decepticon/hyprland.lua /home/nmjohnso/.config/hypr/hyprland.lua
ln -sf /home/nmjohnso/ConfFiles/Themes/Decepticon/hyprpaper.conf /home/nmjohnso/.config/hypr/hyprpaper.conf
ln -sfn /home/nmjohnso/ConfFiles/Themes/Decepticon/waybar /home/nmjohnso/.config/waybar
ln -sfn /home/nmjohnso/ConfFiles/Themes/Decepticon/walker /home/nmjohnso/.config/walker
ln -sf /home/nmjohnso/ConfFiles/Themes/Decepticon/hyprlock.conf /home/nmjohnso/.config/hypr/hyprlock.conf
ln -sfn /home/nmjohnso/ConfFiles/Themes/Decepticon/ghostty /home/nmjohnso/.config/ghostty
ln -sfn /home/nmjohnso/ConfFiles/Themes/Decepticon/nvim /home/nmjohnso/.config/nvim

sudo cp -f /home/nmjohnso/ConfFiles/Themes/Decepticon/etc-plasmalogin.conf.mount /etc/systemd/system/etc-plasmalogin.conf.mount
sudo cp -f /home/nmjohnso/ConfFiles/Themes/Decepticon/plasmalogin.conf /etc/plasmalogin.conf

killall -SIGUSR2 waybar
killall hyprpaper; setsid -f hyprpaper >/dev/null 2>&1
