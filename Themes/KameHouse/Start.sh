#!/bin/bash

sudo cp /home/nmjohnso/ConfFiles/Themes/KameHouse/KameHouse /usr/share/backgrounds/KameHouse

ln -sf /home/nmjohnso/ConfFiles/Themes/KameHouse/hyprland.lua /home/nmjohnso/.config/hypr/hyprland.lua
ln -sf /home/nmjohnso/ConfFiles/Themes/KameHouse/hyprpaper.conf /home/nmjohnso/.config/hypr/hyprpaper.conf
ln -sfn /home/nmjohnso/ConfFiles/Themes/KameHouse/waybar /home/nmjohnso/.config/waybar
ln -sfn /home/nmjohnso/ConfFiles/Themes/KameHouse/walker /home/nmjohnso/.config/walker
ln -sf /home/nmjohnso/ConfFiles/Themes/KameHouse/hyprlock.conf /home/nmjohnso/.config/hypr/hyprlock.conf
ln -sfn /home/nmjohnso/ConfFiles/Themes/KameHouse/ghostty /home/nmjohnso/.config/ghostty
ln -sfn /home/nmjohnso/ConfFiles/Themes/KameHouse/nvim /home/nmjohnso/.config/nvim
sudo cp -f /home/nmjohnso/ConfFiles/Themes/KameHouse/etc-plasmalogin.conf.mount /etc/systemd/system/etc-plasmalogin.conf.mount
sudo cp -f /home/nmjohnso/ConfFiles/Themes/KameHouse/plasmalogin.conf /etc/plasmalogin.conf

killall -SIGUSR2 waybar
killall hyprpaper; setsid -f hyprpaper >/dev/null 2>&1
