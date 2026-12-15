#/bin/bash

ch=$(echo -e "Power off\nReboot\nLock\nLogout" | rofi -dmenu -p "Choice")

case "$ch" in
	"Power off")
		shutdown -h now
		;;
	"Reboot")
		reboot
		;;
	"Lock")
		swaylock
		;;
	"Logout")
	    exec swaymsg exit
		;;
	*)
		exit
		;;
esac
