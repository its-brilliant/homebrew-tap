# Brilliant CLI

Build, test and ship Brilliant apps from your terminal, IDE or AI coding agent.

Full documentation: **https://brilliant.ai/docs/cli**

## Install

### Homebrew (macOS & Linux)

```sh
brew install its-brilliant/tap/brilliant
brilliant --version
```

Upgrade to the latest version:

```sh
brew update && brew upgrade brilliant
```

### Prebuilt binaries

Download prebuilt archives and `SHA256SUMS.txt` for macOS (`arm64`, `x86_64`), Linux (`x86_64`, `arm64`) and Windows (`x86_64`) from [its-brilliant/homebrew-tap Releases](https://github.com/its-brilliant/homebrew-tap/releases).

## 60-second quickstart

```sh
# 1. Sign in (opens browser; use --device over SSH or in headless containers)
brilliant login

# 2. Clone an app locally
brilliant clone <app-slug-or-id>
cd <app-dir>

# 3. Start local development against an isolated sandbox
brilliant dev

# 4. Sync your changes and deploy
git add -A && git commit -m "My changes"
git push
brilliant deploy
```

## Key capabilities

- **Isolated sandbox by default (`brilliant dev`):** Develop locally against your own sandbox database and file scope, with outgoing email and integration writes safely stubbed. Pass `--live` only when you intentionally want live data.
- **Two-way Git sync with Studio:** Pull edits made in Brilliant Studio with `git pull` and push local commits back with `git push` — credentials are minted automatically.
- **Database queries & explorer:** Query app data with `brilliant db query "..." --json` or launch a local browser database explorer with `brilliant db --web`.
- **Schema migrations:** Preview and apply `database/*.surql` files with `brilliant migrate --dry-run`, `brilliant migrate` (sandbox), and `brilliant migrate --live`.
- **Built for AI coding agents & CI:** Run `brilliant --help-json` or `brilliant --help-all` for full command introspection, pass `--json` for structured output, and set `BRILLIANT_CLI_TOKEN` + `BRILLIANT_NO_SPINNER=1` in headless environments.
