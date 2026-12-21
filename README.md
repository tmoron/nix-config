# nix-config

Personal NixOS and home-manager configuration (x86_64-linux).

## Structure

- `flake.nix`: flake defining all NixOS and home-manager configurations
- `osConfigs/`: system-level configuration (hosts: server, vbox, laptop, desktop, iso)
- `homeConfigs/`: home-manager configuration (Hyprland/Wayland desktop, global modules, assets)
- `secrets/`: secrets encrypted with sops-nix (age key, see `.sops.yaml`)

## Highlights

- **AI-powered rofi launcher**: a rofi quick-switch menu with multiple modes:
  app launcher, web search (shortcuts like `nix <pkg>`, `jf`, `gh`, or free
  DuckDuckGo search), and a natural-language mode that talks to a Home
  Assistant conversation agent running a local Ollama LLM, with answers pushed
  back as notifications.
- **ZFS backup pipeline**: sanoid takes hourly/daily/monthly snapshots on the
  server, and syncoid replicates them incrementally over ssh to the desktop
  every hour.
- **Full disk encryption** on the laptop with LUKS.
- **Remote Nix builds**: build machines reachable over ssh through the server.
- **Automated music playlists**: systemd timer jobs that use yt-dlp to
  download daily "jams" and weekly "explo" playlists, tagged with eyed3/jq.
- **Yubikey PAM** authentication with GPG agent integration.
- **Unison sync** keeping home folders in sync with the server.
- **Custom NixOS install ISO** built from the flake, and **weekly automatic
  flake updates** via a Gitea Actions workflow.

## Usage

The host name is read from `/etc/nixosFlakeName`. Override it with `HOST=` when
that file is missing, e.g. for the `ft` home config (no OS config installed) or
to test a configuration without activating it using `MODE=build`.

```sh
make os HOST=desktop             # rebuild NixOS
make os MODE=build HOST=laptop   # build only, without activating
make home HOST=desktop           # rebuild home-manager
make vm HOST=desktop             # build and run a VM
make iso                         # build a custom installation ISO
make update                      # update the flake lock
make cleanup                     # garbage-collect generations
```

## Hosts

NixOS configurations: `server`, `vbox`, `laptop`, `desktop`, `iso`.  
Home-manager configurations: `default`, `ft`, `laptop`, `desktop`, `server`.  
Secrets are managed with sops-nix: `sops secrets/secrets.yaml`.  
