#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

if [ -z "$Didplay" ] && [ "$XDG_VTNR" -eq 1 ]; then
	exec Hyprland
fi
