# dotfiles

Managed with [chezmoi](https://chezmoi.io). Apply with `chezmoi apply`.

## Secrets policy

**This repository contains non-secret configuration only**, so the same source
can be applied on every machine (work laptop and four home machines).

Secrets are machine-local. They stay on the work laptop, in each tool's own
credential store, and are never committed — not even encrypted:

| Secret | Lives in |
|---|---|
| AWS keys | `~/.aws/credentials` (mode 600) |
| GitLab token | `~/.config/glab-cli/config.yml`, via `glab auth login` |
| Google Cloud | `~/.config/gcloud/` |
| GitHub CLI | `~/.config/gh/hosts.yml` |
| SSH keys | `~/.ssh/` |
| Claude/Vertex | `~/.config/claude-code-vertex/env.sh` |

`.chezmoiignore` lists all of them, so `chezmoi add --recursive ~` is safe to
run without capturing a credential. It also excludes `fish_variables` and shell
history: those are machine state, not configuration.

Until 2026-11-27 the AWS keys lived in fish **universal** variables, and
`fish_variables` was tracked here — which put them in a commit. That commit was
never pushed (verified: it is not an ancestor of `origin/main`), the file was
removed from the source, and the keys were moved to `~/.aws/credentials`. If
this repository is ever made public, re-check history first.

### If a secret ever does need to be shared

Prefer, in order:

1. **Re-authenticate on that machine** (`aws configure`, `glab auth login`) —
   nothing to store in git.
2. **chezmoi encryption** (`encryption = "age"`: private key in
   `~/.config/chezmoi/key.txt`, files stored as `encrypted_*.age`). Requires
   distributing the age key out of band, once per machine.
3. **Bitwarden template** (`{{ (bitwarden "item" "...") }}`) — no secret in git
   at all, but adds an unlock step to every apply.

Never: plaintext in a managed file, or in a universal variable.

## Updating configuration

Two workflows. Pick by where you made the change.

> `chezmoi` is installed by mise, so it is **not on a plain bash `$PATH`**. Use
> `mise exec -- chezmoi …`, or run these commands from a fish shell.

### A. You edited a live file (the common case)

```sh
# 1. See what drifted. Column 1 = changed since chezmoi last wrote it;
#    column 2 = what `chezmoi apply` would do. Empty output means in sync.
mise exec -- chezmoi status

# 2. Capture the live content into the source tree.
#    `re-add` is for files already managed; `add` for a file not yet managed.
mise exec -- chezmoi re-add ~/.config/starship.toml

# 3. Review exactly what changed in the repository before committing.
git -C ~/.local/share/chezmoi diff

# 4. Confirm the tree is in sync again.
mise exec -- chezmoi status                    # must print nothing
mise exec -- chezmoi apply --dry-run           # must print nothing

# 5. Commit (and push, when you are ready).
cd ~/.local/share/chezmoi && git add -A && git commit -m "..."
```

### B. You want to change the source first

```sh
mise exec -- chezmoi edit ~/.config/foo     # opens the SOURCE file in $EDITOR
mise exec -- chezmoi diff ~/.config/foo     # what apply would change
mise exec -- chezmoi apply ~/.config/foo    # write it to the live file
mise exec -- chezmoi status                 # must print nothing
```

### Adding, renaming, removing

| Task | Command | Notes |
|---|---|---|
| add a new file | `chezmoi add ~/.config/foo` | prefix `private_` to force mode 0600, `executable_` for +x |
| rename | move it in the source and `chezmoi apply` | |
| stop managing | `chezmoi forget --force ~/.config/foo` | removes it from the source, leaves the live file |
| delete everywhere | `chezmoi destroy ~/.config/foo` | deletes the live file **and** the source entry |

### Propagating to the other machines

```sh
mise exec -- chezmoi update      # git pull + apply
```

Do this on each machine after pushing. A machine that only runs `chezmoi apply`
without pulling will silently stay on the old configuration.

### Never add these

- **Secrets** — see the policy above; they are in `.chezmoiignore`.
- **Generated files** — `fish/completions/`, `fish/functions/fisher.fish`,
  `nvim/lazy-lock.json` is the exception (a deliberate lock, kept on purpose).
- **Machine state** — `fish_variables`, shell history, anything containing a
  path or credential unique to one machine.

`chezmoi add --recursive ~` is safe *because* `.chezmoiignore` exists — but
review the result anyway: an ignore list protects you from known secrets, not
from files you forgot were machine-specific.

### Gotchas that have actually bitten

| Symptom | Cause / fix |
|---|---|
| `chezmoi: command not found` | it comes from mise; use `mise exec -- chezmoi` |
| `could not open a new TTY` | a command wanted confirmation; add `--force` (e.g. `chezmoi forget --force`) |
| `apply` wants to create a file you deleted | the source still has it → `chezmoi forget --force <path>` |
| a file reappears after every upgrade | it is generated → forget it and let the tool recreate it |

## Layout

- `dot_config/` — application config, shared across machines.
- `dot_config/private_fish/` — fish config. `conf.d/` holds abbreviations and
  environment, `completions/` and `functions/fisher.fish` are generated and
  ignored.
- `dot_gitconfig` — shared git config; work email overrides live in
  `~/.gitconfig.local` if needed.
