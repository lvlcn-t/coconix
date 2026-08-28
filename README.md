# coconix 🥥❄️

NixOS and Home Manager configuration for lvlcn-t's private and work machines.
Configuration is composed from reusable features (`leaves`), shared foundations
(`roots`), and small machine/profile selections (`trees`).

## Configurations

| Output | Platform | Role |
| --- | --- | --- |
| `wsl-private` | NixOS-WSL | Private development |
| `wsl-work` | NixOS-WSL | Telekom development |
| `mac-work` | nix-darwin + Home Manager on aarch64-darwin | Work Mac |

The two WSL outputs share `trees/wsl/nixos.nix`; their feature selections live
in `trees/wsl/private.nix` and `trees/wsl/work.nix`. This keeps WSL mechanics in
one place without coupling the private and work profiles.

Usernames, hostnames, and profile paths are defined per machine in
`machines.nix`. The work Mac currently uses `A200150834@T0026fc39f`; changing a
corporate assignment requires editing only that entry.

## Apply

```sh
# NixOS-WSL
sudo nixos-rebuild switch --flake .#wsl-private
sudo nixos-rebuild switch --flake .#wsl-work

# macOS
sudo darwin-rebuild switch --flake .#mac-work
```

## Features

Every directory in `leaves/` is discovered automatically and exposed as
`myFeatures.<name>.enable`. A leaf may contain Home Manager configuration in
`home.nix`, NixOS configuration in `nixos.nix`, or both. A profile enables only
the leaves it needs.

Git owns only common behavior. GitHub identity lives in `github`; the single
`gitlab` feature always configures the `gitlab.com` identity and additionally
configures Telekom GitLab when `my.machine.role = "work"`.

Neovim configuration is pinned from `lvlcn-t/kickstart.nvim`. The OpenCode
feature maintains a real Git checkout at `~/.config/opencode`: private machines
use `lvlcn-t/agents`, while work machines use `red-october/agents`. A failed
authenticated update warns without blocking activation and can be retried with
`opencode-sync`. VS Code extensions come from `nix-vscode-extensions`; the Mac
profile enables every extension listed in the old `Brewfile.vscode`.

## Secrets

Nix does not provision secrets. No token, password, decrypted environment file,
or Bitwarden session is written by this repository.

The `bitwarden-cli` feature supplies three Fish functions:

```fish
bw-unlock
bw-env GITLAB_TOKEN work-gitlab-token glab auth status
bw-lock
```

`bw-unlock` keeps `BW_SESSION` in the current shell. `bw-env` retrieves one
Bitwarden item's password and exposes it only to the invoked process. Item names
and command-specific mappings intentionally remain user- or skill-defined.

Bitwarden still keeps its encrypted local vault cache. Decrypted values and the
session key are never deliberately persisted by this configuration.

Some ecosystem-managed or private tools cannot be fetched during pure Nix
evaluation. Run these explicit commands after the first switch as applicable:

```sh
install-krew-plugins       # work profiles
install-psrule-azure       # Azure profiles
install-component-tools    # work profiles; run with ephemeral GitLab auth
opencode-sync              # retry the role-appropriate agents checkout
```

The first two create ordinary per-user krew and PowerShell state. The latter
two never store a credential; they only use authentication available to the
invoked process. Re-running any command updates or repairs its managed tool.

## macOS note

Home Manager owns the user environment. A minimal nix-darwin layer owns the
system activation and uses the existing Homebrew installation for Docker
Desktop's cask. Auto-update, upgrades, and removal of unrelated brews are all
disabled during activation.
