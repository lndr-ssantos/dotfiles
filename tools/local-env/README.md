# local-env — Machine-local Environment Variables

Manages machine-local environment variables, outside chezmoi.
Installed as `~/.local/bin/local-env`.

### Commands

```
local-env set NAME VALUE   set a variable
local-env unset NAME       remove a variable
local-env get NAME         print the current value
local-env list             list all configured variables
local-env path             print the state file path
local-env edit             open the state file in $EDITOR
```

### How it works

Variables are persisted in `~/.config/local-env/env` (`export NAME=VALUE` format).
An internal registry at `~/.config/local-env/names` lets new shells clear
inherited variables before loading the current state.

`common.zsh` sources these files automatically in every shell.

### Example

```bash
local-env set MY_TOKEN "abc123"
exec zsh
echo $MY_TOKEN  # → abc123

local-env unset MY_TOKEN
exec zsh
echo ${MY_TOKEN:-<unset>}  # → <unset>
```

### Installation via chezmoi

The executable lives at `tools/local-env/bin/local-env` in the repository and is
installed by `run_onchange_install-tools.sh.tmpl` to `~/.local/bin/local-env`.

The state files (`env`, `names`) are local and never managed by chezmoi.
