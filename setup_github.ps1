# ============================================================
#  marauders_map  —  GitHub Setup Script
#  Run this once from PowerShell inside the marauders_map folder
# ============================================================

$repoName   = "marauders_map"
$githubUser = "lakshmipathi17101"

Write-Host "`n=== Step 1: Checking for GitHub CLI ===" -ForegroundColor Cyan
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Host "GitHub CLI not found. Installing via winget..." -ForegroundColor Yellow
    winget install --id GitHub.cli -e --silent
    # Refresh PATH
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
}

Write-Host "`n=== Step 2: Authenticating with GitHub ===" -ForegroundColor Cyan
gh auth status 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "Logging in to GitHub..." -ForegroundColor Yellow
    gh auth login --hostname github.com --git-protocol https --web
}

Write-Host "`n=== Step 3: Initialising local git repo ===" -ForegroundColor Cyan
git init
git config user.name  $githubUser
git config user.email "kvlpvarma3@gmail.com"
git branch -M main
git add .
git commit -m "Initial commit"

Write-Host "`n=== Step 4: Creating GitHub repo and pushing ===" -ForegroundColor Cyan
gh repo create "$githubUser/$repoName" --public --source=. --remote=origin --push

Write-Host "`n✅ Done! Repo is live at: https://github.com/$githubUser/$repoName" -ForegroundColor Green
