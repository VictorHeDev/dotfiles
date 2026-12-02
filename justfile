set shell := ["bash", "-euo", "pipefail", "-c"]

packages_macos := "aliases git ssh zsh ghostty hammerspoon nvim opencode"
packages_linux := "aliases git ssh zsh bash vim nvim opencode"
packages := if os() == "macos" { packages_macos } else { packages_linux }

scripts := "setup_mac.sh setup_linux.sh homebrew.sh"

# list recipes
default:
    @just --list

# lint and verify everything (run before trusting a config change)
check: lint fmt-check nvim-check
    @echo "all checks passed"

# shellcheck every setup script
lint:
    shellcheck {{scripts}}

# fail if a script is not shfmt-formatted
fmt-check:
    shfmt -d {{scripts}}

# format the setup scripts in place
fmt:
    shfmt -w {{scripts}}

# neovim loads the config without errors
nvim-check:
    nvim --headless "+qa"

# preview what stow would change for this OS
stow-check:
    stow --dotfiles -n -v --target "$HOME" {{packages}}

# link the packages for this OS
stow:
    stow --dotfiles -v --target "$HOME" {{packages}}

# remove the links for this OS
unstow:
    stow --dotfiles -D -v --target "$HOME" {{packages}}

# ansible syntax check for automation/
ansible-check:
    ansible-playbook --syntax-check automation/playbooks/site.yml
