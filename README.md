# AI-Driven Investment Platform — Monorepo Scaffold

See Quickstart in earlier message. This zip includes deploy workflows for Vercel (web) and Fly.io/Render (API).


## Quick GitHub Bootstrap (Scripts)
**Bash (macOS/Linux):**
```bash
REPO_NAME=ai-investment-platform GH_ORG= PRIVATE=true ./scripts/bootstrap_github.sh
# then set secrets from a file
echo "(populate .github-secrets.env first)"
./scripts/set_github_secrets.sh <your-github-username-or-org> ai-investment-platform .github-secrets.env
```

**PowerShell (Windows):**
```powershell
.\scriptsootstrap_github.ps1 -RepoName ai-investment-platform -GhOrg "" -Private $true
# then set secrets
.\scripts\set_github_secrets.ps1 -Owner <your-gh-username-or-org> -Repo ai-investment-platform -File .github-secrets.env
```

See `.github/README_SECRETS.md` for what to put in `.github-secrets.env`.
