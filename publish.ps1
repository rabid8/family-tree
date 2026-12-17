# Publishes the family tree site to GitHub Pages.
# First time:  .\publish.ps1 -Repo https://github.com/YOUR-NAME/family-tree.git
# After that:  .\publish.ps1            (optionally -Message "what changed")
param(
  [string]$Repo = "",
  [string]$Message = "Update family tree"
)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

if (-not (Test-Path ".git")) {
  git init -b main | Out-Null
}
if ($Repo) {
  if (git remote) { git remote set-url origin $Repo } else { git remote add origin $Repo }
}
if (-not (git remote)) {
  Write-Host "No GitHub address yet. Run: .\publish.ps1 -Repo https://github.com/YOUR-NAME/family-tree.git"
  exit 1
}

git add -A
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
  git commit -m $Message | Out-Null
  Write-Host "Saved changes: $Message"
} else {
  Write-Host "No new changes to save."
}
git push -u origin main
if ($LASTEXITCODE -ne 0) { Write-Host "Push failed. See the message above."; exit 1 }

$url = (git remote get-url origin) -replace '\.git$',''
if ($url -match 'github\.com[/:]([^/]+)/([^/]+)$') {
  Write-Host ""
  Write-Host "Published. The site updates in a minute or two at:"
  Write-Host ("https://{0}.github.io/{1}/" -f $Matches[1].ToLower(), $Matches[2])
}
