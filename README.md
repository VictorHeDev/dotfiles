# Victor's Dotfiles

Dotfiles for macOS (Apple Silicon), Ubuntu servers, and Debian boxes, managed with [GNU Stow](https://www.gnu.org/software/stow/). Goal: new development environment up and running in <30 minutes.

Devices currently covered:

| Device | OS | Role |
|---|---|---|
| Mac Mini | macOS | Primary workstation |
| Homelab server | Ubuntu (headless) | Docker, monitoring, remote access |
| Future mini PCs | Debian (headless) | Same profile as the Ubuntu server |

## First-time setup

### 1. Create an SSH key for GitHub

[Generate an SSH key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent) and add it to your GitHub account before cloning.

### 2. Clone the repo

```bash
git clone git@github.com:VictorHeDev/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### 3. Run the setup script for your OS

**macOS:**
```bash
./setup_mac.sh

# With Kubernetes tools:
INSTALL_K8S=true ./setup_mac.sh
```

**Ubuntu server:**
```bash
./setup_linux.sh
```

The setup scripts will:
- Install packages
- Set up dotfiles via stow

## Verification

The repo has a [`justfile`](justfile) so config changes can be checked before
they reach another machine:

```bash
just          # list recipes
just check    # shellcheck + shfmt + neovim config load
just stow     # link this OS's packages
just stow-check  # dry run, shows what stow would change
```

`just check` needs `shellcheck` and `shfmt`; `nvim-check` needs Neovim >= 0.11.

## Shell history (atuin)

`atuin` replaces the flat history file with a searchable SQLite database
(Ctrl-R). Local-only by default:

```bash
atuin import auto      # pull in existing zsh history once
atuin search <text>    # or just Ctrl-R
atuin stats
```

Sync across machines is opt-in (`atuin register`) and the hosted service is
paid; `atuin-server` self-hosts for free.

## Machine automation

The [`automation/`](automation/README.md) directory contains the Ansible
foundation for bootstrapping workstations and the Ubuntu homelab. It uses the
stowed `homelab` SSH alias rather than committing connection details. See its
README for clean-controller setup, connection checks, and safe `--check`
previews before applying changes.

## Stow packages

Package files use the `dot-` prefix (`zsh/dot-zshrc` → `~/.zshrc`), so nothing in
the repo is a hidden file. **`--dotfiles` is required on every stow invocation**,
including unstowing — without it stow links `dot-zshrc` literally.

| Package | Contents | macOS | Linux headless |
|---|---|---|---|
| `aliases` | Shell aliases | yes | yes |
| `bash` | `.bashrc` fallback (Debian/Ubuntu default shell) | no | yes |
| `git` | `.gitconfig`, `.gitignore` | yes | yes |
| `ghostty` | Terminal config | yes | no |
| `hammerspoon` | Window management | yes | no |
| `nvim` | Neovim config (`~/.config/nvim`, lazy.nvim) | yes | yes |
| `opencode` | OpenCode config and global `AGENTS.md` | yes | yes |
| `ssh` | SSH config (`homelab`, `github.com`) | yes | yes |
| `vim` | `.vimrc` fallback for boxes without neovim | no | yes |
| `zsh` | `.zshrc`, `.zshenv`, `.zprofile` | yes | yes |

Non-package directories:

| Path | Purpose |
|---|---|
| `automation/` | Ansible playbooks for bootstrapping workstations and the homelab |
| `brew/` | `Brewfile.core` (macOS packages), `Brewfile.k8s` (optional work tools) |
| `docs/` | Notes that stay in the repo (`learn-nvim.md`) |
| `setup_mac.sh`, `setup_linux.sh` | One-shot bootstrap: packages + stow |
| `homebrew.sh` | `brew bundle` against `brew/Brewfile.core` |

Note: OpenCode reads `~/.config/opencode/AGENTS.md` as global instructions, and
falls back to `~/.claude/CLAUDE.md` when that file is absent. The `claude`
package was retired in favour of the former.

To manually stow a package:
```bash
stow --dotfiles --target "$HOME" <package>
```

To preview what stow will do without making changes:
```bash
stow --dotfiles --dry-run --target "$HOME" <package>
```
