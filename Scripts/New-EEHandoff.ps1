[CmdletBinding()]
param(
    [string]$OutputPath
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw 'Git was not found in PATH.'
}

$repoRoot = (& git rev-parse --show-toplevel 2>$null)
if (-not $repoRoot) {
    throw 'Run this script from inside the ee-self-study Git repository.'
}

$repoRoot = [System.IO.Path]::GetFullPath($repoRoot.Trim())
Set-Location $repoRoot

$sourceFiles = @(
    'CONTRIBUTING_AI.md',
    'MASTER_CONTEXT.md',
    'PROGRESS.md',
    'CURRICULUM.md',
    'RESOURCES.md',
    'EQUIPMENT.md'
)

foreach ($relativePath in $sourceFiles) {
    if (-not (Test-Path -LiteralPath (Join-Path $repoRoot $relativePath) -PathType Leaf)) {
        throw "Required handoff file is missing: $relativePath"
    }
}

if (-not $OutputPath) {
    $OutputPath = Join-Path $repoRoot 'exports/EE_HANDOFF.md'
} elseif (-not [System.IO.Path]::IsPathRooted($OutputPath)) {
    $OutputPath = Join-Path $repoRoot $OutputPath
}

$OutputPath = [System.IO.Path]::GetFullPath($OutputPath)
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $OutputPath) | Out-Null

$commitSha = (& git rev-parse HEAD).Trim()
$branchName = (& git branch --show-current).Trim()
$remoteUrl = (& git remote get-url origin 2>$null)
if (-not $remoteUrl) { $remoteUrl = 'No origin remote configured' }
$remoteUrl = $remoteUrl.Trim()

$workingTreeOutput = (& git status --porcelain)
$workingTreeState = if ($workingTreeOutput) { 'DIRTY' } else { 'CLEAN' }
$created = Get-Date -Format 'yyyy-MM-ddTHH:mm:ssK'

$builder = [System.Text.StringBuilder]::new()
[void]$builder.AppendLine('# EE Self-Study Handoff')
[void]$builder.AppendLine()
[void]$builder.AppendLine('## Restore instructions')
[void]$builder.AppendLine()
[void]$builder.AppendLine('Treat the `PROGRESS.md` section in this document as the sole authority for completion state and next action. Do not combine old assignments with newer status fields. If any conflict is found, stop and report it rather than inferring completion.')
[void]$builder.AppendLine()
[void]$builder.AppendLine('Explain where Justin left off, identify the exact next action, and state the represented Git commit. Do not mark anything complete unless `PROGRESS.md` explicitly records it as COMPLETE.')
[void]$builder.AppendLine()
[void]$builder.AppendLine('## Manifest')
[void]$builder.AppendLine()
[void]$builder.AppendLine("- Created: $created")
[void]$builder.AppendLine("- Repository: $remoteUrl")
[void]$builder.AppendLine("- Branch: $branchName")
[void]$builder.AppendLine("- Commit: $commitSha")
[void]$builder.AppendLine("- Working tree: $workingTreeState")
[void]$builder.AppendLine()
[void]$builder.AppendLine('## Source file hashes')
[void]$builder.AppendLine()

foreach ($relativePath in $sourceFiles) {
    $hash = (Get-FileHash -LiteralPath (Join-Path $repoRoot $relativePath) -Algorithm SHA256).Hash.ToLowerInvariant()
    [void]$builder.AppendLine("- ${relativePath}: $hash")
}

foreach ($relativePath in $sourceFiles) {
    [void]$builder.AppendLine()
    [void]$builder.AppendLine('---')
    [void]$builder.AppendLine()
    [void]$builder.AppendLine("# BEGIN SOURCE FILE: $relativePath")
    [void]$builder.AppendLine()
    $content = Get-Content -LiteralPath (Join-Path $repoRoot $relativePath) -Raw
    [void]$builder.AppendLine($content.TrimEnd())
    [void]$builder.AppendLine()
    [void]$builder.AppendLine("# END SOURCE FILE: $relativePath")
}

[System.IO.File]::WriteAllText($OutputPath, $builder.ToString(), [System.Text.UTF8Encoding]::new($false))
$handoffHash = (Get-FileHash -LiteralPath $OutputPath -Algorithm SHA256).Hash.ToLowerInvariant()

Write-Host "Created: $OutputPath"
Write-Host "Commit: $commitSha"
Write-Host "Working tree: $workingTreeState"
Write-Host "SHA-256: $handoffHash"

if ($workingTreeOutput) {
    Write-Warning 'The working tree is DIRTY. Commit or discard changes, then regenerate before using this as an authoritative handoff.'
}
