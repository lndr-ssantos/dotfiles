# AGENTS.md — check-dotfiles

### Responsibility

`check-dotfiles` runs as a pre-commit hook on every commit in this repository.
False positives block legitimate commits. False negatives let secrets through.
Test both sides when changing patterns.

### Language and dependencies

Python 3, stdlib only. No external dependencies.

### Code patterns

#### Adding a new block pattern

Add to `BLOCK_PATTERNS` as a tuple `(slug, compiled_regex, human_description)`.
Test against common false positives before adding.

#### Adding a new warning pattern

Add to `WARN_PATTERNS` with the same format.

#### Adding a new repo-installed command

Add the binary name to `REPO_INSTALLED`. That avoids an "uninstalled-alias"
false positive for aliases that reference the new tool.

#### Adding a new blocked external service

Add to the regex in `EXTERNAL_SERVICE_RE`. Use a non-capturing group when
needed to avoid conflicts with the `\1` group used in the error message.

### Do not change

- Exit code: `sys.exit(1)` only when there are blocks, never for warnings.
- The `# check-dotfiles: ignore` marker — it is documented in the README and AGENTS.md.
- `inside_guard` logic: aliases inside `if command -v ... fi` do not warn as
  "uninstalled-alias" because they are already guarded.

### Before editing

1. When adding a block pattern: test against the repo itself with `--all`.
2. When adding a command to `REPO_INSTALLED`: verify the binary name is correct.

### Required validation

After any change:

```bash
pytest tools/check-dotfiles/tests/ -v
chezmoi apply
check-dotfiles --all        # should have no false positives in the repo
```

For new block patterns, add a test in `tests/test_block_patterns.py` with
`# check-dotfiles: ignore` on the test pattern line. Do not rely on manual
testing only — the pattern needs suite coverage.

### Suppressing false positives in the repo

Add `# check-dotfiles: ignore` to the line — never weaken the pattern to work
around a specific case.

### Commits

Use `fix(check-dotfiles):` or `feat(check-dotfiles):` as the prefix.
