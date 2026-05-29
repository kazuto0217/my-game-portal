$ErrorActionPreference = "Stop"

# Git initialization
if (!(Test-Path .git)) {
    Write-Output "=== Git Init ==="
    git init
    git config user.name "kazuto0217"
    git config user.email "kazuto0217@users.noreply.github.com"
    git remote add origin https://github.com/kazuto0217/my-game-portal.git
    git branch -M main
}

# Staging changes
Write-Output "=== Git Add ==="
git add .

# Committing changes
$status = git status --porcelain
if ($status) {
    Write-Output "=== Git Commit ==="
    git commit -m "Update portal via Antigravity"
} else {
    Write-Output "=== No Changes ==="
}

# Pushing to GitHub
Write-Output "=== Git Push ==="
git push -u origin main

Write-Output "=== Sync Complete! ==="
