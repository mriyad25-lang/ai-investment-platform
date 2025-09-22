Param(
  [string]$RepoName = "ai-investment-platform",
  [string]$GhOrg = "",
  [bool]$Private = $true,
  [string]$Remote = "origin"
)

# Requires: gh CLI, git
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { Write-Error "GitHub CLI 'gh' not found."; exit 1 }
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Write-Error "git not found."; exit 1 }

if (-not (Test-Path ".git")) {
  git init | Out-Null
  git add .
  git commit -m "chore: bootstrap scaffold" | Out-Null
  git branch -M main
}

$visibility = "--private"
if (-not $Private) { $visibility = "--public" }

try {
  if ($GhOrg -ne "") {
    gh repo create "$GhOrg/$RepoName" $visibility --source=. --remote=$Remote --push
  } else {
    gh repo create "$RepoName" $visibility --source=. --remote=$Remote --push
  }
}
catch {
  Write-Host "Repo may already exist; attempting to set remote and push..."
  if ($GhOrg -ne "") {
    $url = "https://github.com/$GhOrg/$RepoName.git"
  } else {
    $user = (gh api user --jq ".login")
    $url = "https://github.com/$user/$RepoName.git"
  }
  if (-not (git remote | Select-String -Pattern "^$Remote$")) {
    git remote add $Remote $url
  }
  git push -u $Remote main
}

Write-Host "Done. Repository is pushed."
