[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [ValidateNotNullOrEmpty()]
    [string]$Message
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw 'Git was not found in PATH.'
}

$repoRoot = (& git rev-parse --show-toplevel 2>$null)
if (-not $repoRoot) {
    throw 'Run this script from inside the ee-self-study Git repository.'
}

Set-Location $repoRoot

Write-Host "Repository: $repoRoot"
& git status --short

if ($LASTEXITCODE -ne 0) { throw 'git status failed.' }

& git add --all
if ($LASTEXITCODE -ne 0) { throw 'git add failed.' }

& git diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host 'No staged changes. Nothing to commit.'
    exit 0
}

& git commit -m $Message
if ($LASTEXITCODE -ne 0) { throw 'git commit failed.' }

& git push
if ($LASTEXITCODE -ne 0) { throw 'git push failed.' }

Write-Host 'Commit and push completed successfully.'
