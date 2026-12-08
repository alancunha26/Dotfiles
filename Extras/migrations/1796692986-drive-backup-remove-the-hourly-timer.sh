echo "Removing drive-backup's hourly timer (backups start from the cloud on the bar now)"

# The timer's file is gone from the repo, so disable can't find it: stop it and drop its
# enablement link by hand. `dots link` then removes the stale link to the deleted file.
if systemctl --user is-active -q drive-backup.timer 2>/dev/null; then systemctl --user stop drive-backup.timer; fi
rm -f "$HOME/.config/systemd/user/timers.target.wants/drive-backup.timer"
# the old on/off switch for automatic backups
rm -f "${XDG_STATE_HOME:-$HOME/.local/state}/drive-backup/auto"
