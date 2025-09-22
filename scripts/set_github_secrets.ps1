Param(
  [Parameter(Mandatory=$true)][string]$Owner,
  [Parameter(Mandatory=$true)][string]$Repo,
  [string]$File = ".github-secrets.env"
)

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { Write-Error "GitHub CLI 'gh' not found."; exit 1 }
if (-not (Test-Path $File)) { Write-Error "Secrets file not found: $File"; exit 1 }

Get-Content $File | ForEach-Object {
  $line = $_.Trim()
  if ($line -eq "" -or $line.StartsWith("#")) { return }
  $kv = $line.Split("=",2)
  $key = $kv[0].Trim()
  $val = $kv[1].Trim().Trim('"').Trim("'")
  Write-Host "Setting secret: $key"
  $val | gh secret set $key --repo "$Owner/$Repo" --body -
}

Write-Host "All secrets set for $Owner/$Repo."
