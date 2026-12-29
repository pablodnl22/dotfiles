PLAY = cd ansible && ansible-playbook

.PHONY: common i3 hyprland check-common check-i3 check-hyprland

# Shared tools only
common:
	$(PLAY) playbooks/common.yml -K

# Shared tools + i3 (X11)
i3:
	$(PLAY) playbooks/i3.yml -K

# Shared tools + Hyprland (Wayland, Arch only)
hyprland:
	$(PLAY) playbooks/hyprland.yml -K

# Dry runs: show what would change
check-common check-i3 check-hyprland: check-%:
	$(PLAY) playbooks/$*.yml -K --check --diff
