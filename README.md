# Dotfiles

<p align="center">

![chezmoi](https://img.shields.io/badge/chezmoi-dotfiles-blue)
![shell](https://img.shields.io/badge/shell-zsh-green)
![platform](https://img.shields.io/badge/platform-Linux-lightgrey)

</p>

Personal, reproducible shell environment managed with [chezmoi](https://www.chezmoi.io/).

This repository provides a portable developer workstation setup with shared shell improvements, automated CLI tooling installation, machine-specific configuration profiles, and support for machine-local configuration outside version control.

### Features

- Centralized ZSH configuration
- Linux support (personal and work machines)
- Automated CLI installation
- Machine/profile separation
- Machine-local configuration via `local-env` and `local.zsh`
- Secret scanner pre-commit hook (`check-dotfiles`)
- Local shell manager (`localz`)
- Git identity managed per-machine via `local-env`
- bat and delta pre-configured
- Secret-safe — never commits credentials or private references
- Test suite for all custom tools

### Supported Machines

| Machine        | Profile    | Role             |
| -------------- | ---------- | ---------------- |
| Personal Linux | `personal` | `personal-linux` |
| Work Linux     | `work`     | `work-linux`     |

### Structure

```text
.
├── .chezmoi.yaml.tmpl
├── .chezmoiscripts/
├── .chezmoiignore
├── AGENTS.md
├── README.md
├── requirements-dev.txt
├── tests/                          ← integration tests (repo structure, shell syntax)
├── tools/                          ← custom CLI utilities
│   ├── check-dotfiles/
│   ├── local-env/
│   └── localz/
├── dot_zshrc.tmpl
└── private_dot_config/
    ├── bat/config
    ├── delta/config
    ├── starship.toml
    └── zsh/
        ├── common.zsh
        ├── personal.zsh
        ├── work.zsh
        └── hosts/
            ├── personal-linux.zsh
            └── work-linux.zsh
```

Each tool under `tools/` has its own `bin/`, `README.md`, and `AGENTS.md`.

### Configuration Model

```text
.zshrc
├── common.zsh
├── profile
│   ├── personal.zsh
│   └── work.zsh
└── host
    ├── personal-linux.zsh
    └── work-linux.zsh
```

Shared behavior belongs in `common.zsh`. Profile-specific in `personal.zsh` / `work.zsh`. Machine-specific in the corresponding host file.

Machine-local configuration that must not be synchronized is kept outside chezmoi.

### Custom Tools

| Tool             | Description                                          |
| ---------------- | ---------------------------------------------------- |
| `local-env`      | Machine-local environment variables, outside chezmoi |
| `localz`         | Manage `~/.config/zsh/local.zsh`                     |
| `check-dotfiles` | Secret scanner, runs as pre-commit hook              |

Installed to `~/.local/bin/` via `run_onchange_install-tools.sh.tmpl`. See each tool's `README.md` for usage.

### Tooling

#### Shell

- zsh-autosuggestions
- zsh-syntax-highlighting
- zsh-history-substring-search

#### Navigation

- zoxide
- fzf

#### Search

- ripgrep (`rgrep` alias)
- fd (`ff` alias)

POSIX `find` and `grep` are not replaced — shell tools and SDKs may depend on their standard behavior.

#### File Viewing

- bat (`cat` alias)
- eza (`ll`, `tree` aliases)

#### Git

- git-delta (side-by-side diffs, navigation)

#### Prompt

- [Starship](https://starship.rs) — requires a [Nerd Font](https://www.nerdfonts.com) in the terminal (Konsole: Settings → Edit Current Profile → Appearance)

### Installation

#### Prerequisites

The prompt uses [Starship](https://starship.rs) with icons that require a [Nerd Font](https://www.nerdfonts.com) in your terminal. Install the font on the machine that runs Konsole (or another terminal), then select it in the profile.

#### Linux

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply <repository>
```

Or, from a local copy of this repository:

```bash
cp ~/.zshrc ~/.zshrc.bak
chezmoi init --source /path/to/dotfiles
ln -s /path/to/dotfiles ~/.local/share/chezmoi
chezmoi diff
chezmoi apply
```

When prompted, enter the profile (`personal` or `work`) and role (`personal-linux` or `work-linux`).

On the work machine: `work` + `work-linux`. On the personal machine: `personal` + `personal-linux`.

### Bootstrap Scripts

Scripts in `.chezmoiscripts/` run automatically during `chezmoi apply`:

```text
01-install-zsh          → installs zsh + sets as default shell (Linux)
03-install-oh-my-zsh    → installs oh-my-zsh
04-install-zsh-plugins  → clones zsh plugins
06-configure-git        → sets git identity, wires delta config
install-cli-tools       → installs CLI tools (re-runs when content changes)
install-git-hooks       → installs pre-commit scanner hook
install-tools           → installs custom tools from tools/ (re-runs on version bump)
```

All scripts are idempotent.

### Machine-local Configuration

```text
common.zsh
├── local-env       → machine-local environment variables
└── local.zsh       → other machine-local shell configuration
```

Use `local-env` for environment variables (including `GIT_NAME` and `GIT_EMAIL`). Use `~/.config/zsh/local.zsh` as a generic escape hatch for local shell behavior.

Neither file is managed by chezmoi or committed.

```bash
local-env set GIT_EMAIL "you@example.com"
local-env set GIT_NAME "Your Name"
```

### Testing

```bash
pip install pytest
pytest tools/ tests/ -v
```

Tests covering all custom tools, repo structure consistency, and zsh file syntax.

### Secrets

Never commit tokens, passwords, credentials, private keys, or authentication material. Machine-local values stay outside chezmoi. The `check-dotfiles` pre-commit hook enforces this automatically.

### Git Workflow

Conventional Commits — `type(scope): description`.

Allowed types: `feat`, `fix`, `docs`, `refactor`, `chore`, `test`, `build`, `ci`.

Before committing:

```bash
git diff && git status && chezmoi diff
pytest tools/ tests/
```

### License

MIT
