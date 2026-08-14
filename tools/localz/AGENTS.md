# AGENTS.md — localz

### Responsibility

`localz` manages `~/.config/zsh/local.zsh`. That file is machine-local and never
managed by chezmoi.

### Language and dependencies

Python 3, stdlib only. No external dependencies.

### Code patterns

- `ensure_file` creates the file with an explanatory header if it does not exist. Keep the header.
- `cmd_add` checks for duplicates before writing. Keep that check.
- The file is opened in append mode (`"a"`) — never rewrite the whole file when adding an alias.

### Intentional limits

`localz add` only adds simple aliases. Functions and more complex configuration
must go through `localz edit`. Do not extend `cmd_add` to support functions —
the complexity is not worth it.

### Do not change

- Mode `600` on the file created by `ensure_file`.
- The `alias NAME='CMD'` write format (single quotes).

### Before editing

1. Do not extend `cmd_add` beyond simple aliases.

### Required validation

```bash
pytest tools/localz/tests/ -v
chezmoi apply
localz --help               # should print without error
localz add TEST_ALIAS 'echo test'
localz list                 # should show the alias
localz show                 # should show the updated contents
```

Check that the file keeps mode 600:

```bash
stat -c "%a" ~/.config/zsh/local.zsh   # should print: 600
```

### Commits

Use `fix(localz):` or `feat(localz):` as the prefix.
