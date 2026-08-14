# AGENTS.md — local-env

### Responsibility

`local-env` is loaded by every new shell via `common.zsh`. Bugs here affect
shell startup on the machine.

### Language and dependencies

Python 3, stdlib only. No external dependencies.

### Critical invariants

- `names` records **all** variables that have ever been managed, including removed
  ones. That lets `common.zsh` clear inherited variables even after an `unset`.
  Never remove a name from the `names` registry on `unset`.

- The `env` and `names` files have mode `600` and the directory `700`.
  `ensure_storage` reapplies this on every operation — keep that behavior.

- `write_vars` uses `shlex.quote` to escape values. Never write unescaped values
  to the file.

### Do not change

- The `export NAME=VALUE` format in the `env` file — `common.zsh` depends on it.
- `cmd_edit` behavior: after a manual edit, it syncs `names` with the variables
  present in the file so names added by hand are not lost.

### Before editing

1. Never remove a name from the `names` registry on `unset`.
2. Never write values without `shlex.quote` in the `env` file.

### Required validation

```bash
pytest tools/local-env/tests/ -v
chezmoi apply

local-env set TEST_LOCAL_ENV "hello world"
exec zsh
echo "$TEST_LOCAL_ENV"                      # should print: hello world

local-env unset TEST_LOCAL_ENV
exec zsh
echo "${TEST_LOCAL_ENV:-<unset>}"           # should print: <unset>
```

The second `exec zsh` validates that the name was registered in `names` and the
variable is cleared even when inherited from the parent environment.

### Commits

Use `fix(local-env):` or `feat(local-env):` as the prefix.
