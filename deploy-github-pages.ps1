param(
    [Parameter(Mandatory = $true)]
    [string]$RepoUrl
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git is not installed. Install Git from https://git-scm.com/ and run this script again."
    exit 1
}

Push-Location $PSScriptRoot
try {
    if (-not (Test-Path ".git")) {
        git init
        git branch -M main
    }

    git add index.html manifest.webmanifest sw.js icon.svg icon-192.png icon-512.png README.md .github/workflows/deploy-pages.yml
    $status = git status --porcelain
    if ($status) {
        git commit -m "Deploy GuruSpeak standalone web app"
    }

    $existingRemote = git remote get-url origin 2>$null
    if ($existingRemote) {
        git remote set-url origin $RepoUrl
    } else {
        git remote add origin $RepoUrl
    }

    git push -u origin main
    Write-Host ""
    Write-Host "Pushed! Now enable GitHub Pages in your repo:" -ForegroundColor Green
    Write-Host "  Settings -> Pages -> Build and deployment -> Source: GitHub Actions"
}
finally {
    Pop-Location
}
