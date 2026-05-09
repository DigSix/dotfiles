state = $(hyprctl activewindow -j | jq -r '.floating')

if ["$state" = "false"]; then
	hyprctl dispatch togglefloating
	hyprctl dispatch resizeactive exact 1280 720
	hyprctl dispatch moveactive exact 0 0
else
	hyprctl dispatch togglefloating
fi
