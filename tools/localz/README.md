# localz — Local Shell Manager

Manages `~/.config/zsh/local.zsh`, the machine-local shell config file.
Installed as `~/.local/bin/localz`.

### Commands

```
localz edit           open local.zsh in $EDITOR
localz show           print the contents of local.zsh
localz list           list aliases and functions defined in local.zsh
localz add NAME CMD   append an alias to local.zsh
```

### When to use

Use `localz` for shell configuration that is specific to one machine and should
not enter the repository — aliases for local services, machine-specific paths, etc.

For environment variables, prefer `local-env`.

### Example

```bash
localz add myapp 'docker compose -f ~/projects/myapp/docker-compose.yml'
localz list
# ALIASES
#   myapp  docker compose -f ~/projects/myapp/docker-compose.yml
```

### Installation via chezmoi

The executable lives at `tools/localz/bin/localz` in the repository and is
installed by `run_onchange_install-tools.sh.tmpl` to `~/.local/bin/localz`.

`~/.config/zsh/local.zsh` is local and never managed by chezmoi.
