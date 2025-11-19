Param(
  [string]$RepoName = "smart-chef-privacy",
  [string]$User = "YOUR_USERNAME"
)

Write-Host "Initializing local git repo..." -ForegroundColor Cyan
if (-not (Test-Path .git)) { git init }

git add .
if (-not (git log --oneline *>$null)) {
  git commit -m "Initial privacy policy"
} else {
  git commit -m "Update privacy policy" 2>$null
}

$remoteUrl = "https://github.com/$User/$RepoName.git"

if (-not (git remote *>$null | Select-String origin)) {
  Write-Host "Adding remote $remoteUrl" -ForegroundColor Yellow
  git remote add origin $remoteUrl
}

git branch -M main
Write-Host "Pushing to $remoteUrl" -ForegroundColor Cyan
git push -u origin main

Write-Host "\nNext step: Enable GitHub Pages (Settings -> Pages -> Deploy from a branch: main / root)." -ForegroundColor Green
Write-Host "Public URL (EN): https://$User.github.io/$RepoName/" -ForegroundColor Magenta
Write-Host "Public URL (FR): https://$User.github.io/$RepoName/fr/" -ForegroundColor Magenta
