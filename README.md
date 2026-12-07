# For a fresh install

## Manual steps

1. Install git: `sudo apt install -y git`

1. Copy an existing SSH key into `~/.ssh`

1. Clone this repo: `git clone git@github.com:lorden/dotfiles.git ~/dotfiles`

1. Run init file: `./dotfiles/init.sh`

## Hyprland desktop

Config lives in `desktop/` and is symlinked into `~/.config` and
`~/.local/share/desk`, so edits on any machine land in this repo.
It's included in `init.sh` (via `ansible/ubuntu_setup.yml`). To run just the desktop:

```sh
ansible-playbook ansible/desktop_setup.yml -K            # packages + config
ansible-playbook ansible/desktop_setup.yml --tags links  # config only, no sudo
```

Then log out and pick **Hyprland (uwsm-managed)** on the login screen. The plain
**Hyprland** session also works and is the fallback.

- Themes: Super+Ctrl+T, or `~/.local/share/desk/bin/desk-theme-set <name>`.
  The chosen theme lives in `~/.local/state/desk` (per machine, not in the repo).
- Focus mode: Super+Ctrl+F (`desk-focus`) starts a timed session that keeps only
  the allowed apps on screen and shows the task in a banner under the bar
  (`desktop/config/waybar/focus.*`). It drives `focus-session` from the
  focus-tracker project (`~/personal/code/productivity`, not installed by this);
  profiles live in `~/.config/focus-tracker/config.toml`.
- `~/.config/hypr/monitors.conf` is per machine (scale/layout): seeded from
  `desktop/config/hypr/monitors.default.conf` once, never overwritten.
- Session services (bar, notifications, volume pop-up, idle, kanshi, applets,
  clipboard, wallpaper, automount) are systemd user units in
  `desktop/config/systemd/user`, grouped by `desk-session.target`, and restart
  if they exit. Check them with
  `systemctl --user list-dependencies desk-session.target`; logs with
  `journalctl --user -u <unit>`. XDG autostart is masked for this session.
- Existing files are moved to `*.pre-dotfiles` before being replaced by links.
- Not installed by this: Google Chrome (`$browser`) and Obsidian (bound to keys in `bindings.conf`).
