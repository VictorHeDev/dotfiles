# Global instructions

## Environment
- **OS**: macOS (Apple Silicon) and Ubuntu/Debian Linux
- **Shell**: zsh with Starship prompt
- **Editor**: neovim (`nvim`)
- **Terminal**: Ghostty
- **Dotfiles**: GNU Stow at `~/dotfiles`. Package files use the `dot-` prefix
  (`zsh/dot-zshrc` → `~/.zshrc`), so every stow invocation needs `--dotfiles`.

## Code Style
- Prefer concise, minimal solutions — no over-engineering
- No unnecessary comments; only add them when the why is non-obvious
- No docstrings or multi-line comment blocks
- Don't add error handling for scenarios that can't happen
- Default to no emojis in code or output unless asked

## Responses
- Keep responses short and direct
- No trailing summaries of what was just done
- No unsolicited refactors or feature additions beyond what was asked

## Tools & Packages
- Package manager: Homebrew on macOS, apt on Linux
- Python version management: uv (`uv python`, `uv venv`, `uvx`)
- Git UI: lazygit
- Docker UI: docker compose (`dc` alias)
- Always prefer ripgrep (`rg`) over grep, `fd` over find, `bat` over cat when available

## Repository Context
- Work projects live under `~/work/` (separate git identity via `includeIf` in `.gitconfig`)
- Homelab server: SSH alias `homelab` (192.168.1.25, user `wood`), Ubuntu headless
