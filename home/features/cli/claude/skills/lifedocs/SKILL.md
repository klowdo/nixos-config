---
name: lifedocs
description: Keep Felix's life documentation in ~/docs current. Use after changing anything it documents (network, self-hosted services, backups, devices, Home Assistant, NixOS hosts, household contracts, vehicles, work assignments or CV) or when asked to document, look up or update the docs.
user-invocable: true
---

# lifedocs

The repo is `~/docs` (remote `github.com/klowdo/docs`). Its `AGENTS.md` is the single source of truth for rules: no secrets, frontmatter, commit style, layout. Read it first, every run.

## Steps

1. **Sync.** `git -C ~/docs pull --rebase`. git-sync and the phone also push here, so a stale checkout means a rejected push.
2. **Locate.** Map the change to its page(s) under `~/docs/docs/`. A change usually touches more than one page: the thing itself, its section `index.md`, any runbook that names it, and `EMERGENCY.md` if a step there no longer holds. Done when every page that mentions the changed thing is on your list (`grep -rl` the name).
3. **Gather facts from the source of truth**, never from memory:
   - Network: the `unifi-network` skill, read-only.
   - Work/CV: `~/dev/github/Resume/profile.yaml` (and `profile-*.yaml` variants). The CV wording leads; docs add the business side.
   - Nix hosts: `~/.dotfiles`.
   - Anything only Felix knows: write `TODO`, and list it in your reply.
4. **Edit.** New page, from `~/docs`: `go run ./tools/lifedocs new <type> <id> docs/<dir> "<Title>"` (types in `schemas/types.yaml`). An `index.md` takes its folder name as `id`. Bump `last_verified` only for facts you actually read from a live source this run.
5. **Log.** One line in `docs/CHANGELOG.md` under the current month.
6. **Check.** From `~/docs`, `go run ./tools/lifedocs lint docs` is green.
7. **Commit** in `AGENTS.md` style, through the hooks: `nix shell nixpkgs#pre-commit -c git commit -m "docs(<id>): …"` (gitleaks runs here). Push. Done when `git status -sb` shows `main...origin/main` with nothing ahead.

## Reply

The pages changed, what was verified live, and every `TODO` left for Felix.
