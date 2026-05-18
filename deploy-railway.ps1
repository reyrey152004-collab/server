# Helper script for preparing this project for GitHub and Railway deployment.
# Run this after you have Git installed on your machine.

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Host 'Git is not installed. Please install Git from https://git-scm.com/downloads and rerun this script.' -ForegroundColor Red
  exit 1
}

Write-Host 'Initializing local Git repository...'
git init

git add .

git commit -m "Initialize Railway-ready server"

Write-Host 'Repository initialized and committed locally.' -ForegroundColor Green
Write-Host 'Next steps:'
Write-Host '1. Create a GitHub repository.'
Write-Host '2. Add the remote and push:'
Write-Host "   git remote add origin https://github.com/<your-username>/<your-repo>.git"
Write-Host '   git branch -M main'
Write-Host '   git push -u origin main'
Write-Host '3. Open Railway and connect the GitHub repository.'
