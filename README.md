# dotfiles

[![chezmoi](https://img.shields.io/badge/dotfiles-chezmoi-89b4fa)](https://github.com/twpayne/chezmoi)
![Linux](https://img.shields.io/badge/Linux-f9e2af?logo=linux&logoColor=1e1e2e)
![Bash](https://img.shields.io/badge/Bash-a6e3a1?logo=gnubash&logoColor=1e1e2e)
![Zsh](https://img.shields.io/badge/Zsh-cba6f7?logo=zsh&logoColor=1e1e2e)

## Layout

- `linux/` — Managed by [chezmoi](https://github.com/twpayne/chezmoi)
- `windows/` — Reference only

## Linux

### Dual-user shell workflow

Human and AI agent operations are separated across two users to keep permissions isolated:

- `owner` — Primary user account holding personal files and full control
- `agent` — Restricted user account used for running assisted or autonomous agents

### Shell configuration

`bash` and `zsh` source shared scripts from `.config/shellrc/`.

- `file` — File permission sharing helpers
- `git` — Git aliases and helpers
- `lib` — Support for `$(this)`, `$(here)` and basic debugging in `env.sh`
- `owner` — Owner-side functions
- `proxy` — Network proxy configuration
- `sudo` — Cross-user helpers
- `workspace` — Project directory navigation

## License

[MIT](LICENSE)
