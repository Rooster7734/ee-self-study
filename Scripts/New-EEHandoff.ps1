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

$requiredFiles = @(
    'README.md',
    'CONTRIBUTING_AI.md',
    'MASTER_CONTEXT.md',
    'PROGRESS.md',
    'CURRICULUM.md',
    'RESOURCES.md',
    'EQUIPMENT.md',
    'Context_Restores/EE_CONTEXT_RESTORE.md'
)

foreach ($relativePath in $requiredFiles) {
    $fullPath = Join-Path $repoRoot $relativePath
    if (-not (Test-Path -LiteralPath $fullPath -PathType Leaf)) {
        throw "Required handoff file is missing: $relativePath"
    }
}

if (-not $OutputPath) {
    $OutputPath = Join-Path $repoRoot 'exports/EE_HANDOFF.zip'
}
elseif (-not [System.IO.Path]::IsPathRooted($OutputPath)) {
    $OutputPath = Join-Path $repoRoot $OutputPath
}

$OutputPath = [System.IO.Path]::GetFullPath($OutputPath)
$outputDirectory = Split-Path -Parent $OutputPath
New-Item -ItemType Directory -Force -Path $outputDirectory | Out-Null

$commitSha = (& git rev-parse HEAD).Trim()
$branchName = (& git branch --show-current).Trim()
$remoteUrl = (& git remote get-url origin 2>$null)
if (-not $remoteUrl) { $remoteUrl = 'No origin remote configured' }
$remoteUrl = $remoteUrl.Trim()

$workingTree = (& git status --porcelain)
if ($workingTree) {
    $workingTreeState = 'DIRTY - uncommitted changes existed when this package was created'
} else {
    $workingTreeState = 'CLEAN'
}

$timestamp = Get-Date -Format 'yyyy-MM-ddTHH:mm:ssK'
$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("EE_HANDOFF_" + [guid]::NewGuid().ToString('N'))
$payloadRoot = Join-Path $tempRoot 'EE_HANDOFF'
New-Item -ItemType Directory -Force -Path $payloadRoot | Out-Null

try {
    foreach ($relativePath in $requiredFiles) {
        $source = Join-Path $repoRoot $relativePath
        $destination = Join-Path $payloadRoot $relativePath
        $destinationDirectory = Split-Path -Parent $destination
        New-Item -ItemType Directory -Force -Path $destinationDirectory | Out-Null
        Copy-Item -LiteralPath $source -Destination $destination -Force
    }

    $manifestLines = @(
        '# EE Handoff Manifest',
        '',
        "Created: $timestamp",
        "Repository: $remoteUrl",
        "Branch: $branchName",
        "Commit: $commitSha",
        "Working tree: $workingTreeState",
        '',
        '## Included files and SHA-256 hashes',
        ''
    )

    foreach ($relativePath in $requiredFiles) {
        $packagedFile = Join-Path $payloadRoot $relativePath
        $hash = (Get-FileHash -LiteralPath $packagedFile -Algorithm SHA256).Hash.ToLowerInvariant()
        $manifestLines += "- $relativePath  $hash"
    }

    $manifestPath = Join-Path $payloadRoot 'MANIFEST.md'
    $manifestLines | Set-Content -LiteralPath $manifestPath -Encoding utf8

    $prompt = @'
Resume my electrical engineering curriculum from the attached EE_HANDOFF.zip package.

Read EE_HANDOFF/MANIFEST.md first. Then read CONTRIBUTING_AI.md, MASTER_CONTEXT.md, PROGRESS.md, and only the relevant section of CURRICULUM.md. Tell me exactly where I left off and what I should work on next. Do not mark anything complete unless PROGRESS.md records it as complete.

The authoritative repository is:
https://github.com/Rooster7734/ee-self-study
'@
    $prompt | Set-Content -LiteralPath (Join-Path $payloadRoot 'START_HERE.txt') -Encoding utf8

    if (Test-Path -LiteralPath $OutputPath) {
        Remove-Item -LiteralPath $OutputPath -Force
    }

    Compress-Archive -Path $payloadRoot -DestinationPath $OutputPath -CompressionLevel Optimal

    $zipHash = (Get-FileHash -LiteralPath $OutputPath -Algorithm SHA256).Hash.ToLowerInvariant()
    Write-Host "Created: $OutputPath"
    Write-Host "Commit: $commitSha"
    Write-Host "Working tree: $workingTreeState"
    Write-Host "SHA-256: $zipHash"

    if ($workingTree) {
        Write-Warning 'The working tree was not clean. Commit or discard changes and regenerate the handoff before using it as an authoritative restore package.'
    }
}
finally {
    if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force
    }
}
