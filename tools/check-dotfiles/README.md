# check-dotfiles — Secret Scanner

Scans the dotfiles repository for secrets, private IPs, infrastructure hostnames,
and aliases that reference external services not installed by this repo.
Installed as `~/.local/bin/check-dotfiles` and wired as a pre-commit hook.

### Commands

```
check-dotfiles --staged   scan git-staged files (used by the pre-commit hook)
check-dotfiles --all      scan all files tracked by git
check-dotfiles FILE       scan specific file(s)
```

### What it blocks (commit aborted)

- Private keys (`-----BEGIN ... PRIVATE KEY`)
- AWS access keys (`AKIA...`)
- GitHub tokens (`ghp_`, `gho_`, `ghu_`, `ghs_`, `ghr_`)
- Generic password/token/secret assignments
- Public EC2 hostnames (`ec2-*.compute.amazonaws.com`)
- Aliases referencing external services (open-webui, nginx, etc.)

### What it warns about (commit allowed)

- IPv4 addresses (except loopback and documentation ranges)
- Aliases whose commands are not installed by this repository

### Suppressing false positives

Add `# check-dotfiles: ignore` at the end of the line.

### Adding new repo-installed commands

Update `REPO_INSTALLED` at the top of the script so aliases that reference the
new command do not warn.

### Installation via chezmoi

The executable lives at `tools/check-dotfiles/bin/check-dotfiles` in the
repository and is installed by `run_onchange_install-tools.sh.tmpl` to
`~/.local/bin/check-dotfiles`.

The pre-commit hook is installed by `run_onchange_install-git-hooks.sh.tmpl`.
