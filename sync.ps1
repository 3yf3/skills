<#
.SYNOPSIS
    Sync skills in this repository to Antigravity, Codex, and rebuild ChatGPT export packages.
.EXAMPLE
    .\sync.ps1
    .\sync.ps1 -Pull
    .\sync.ps1 -BuildOnly
#>
[CmdletBinding()]
param(
    [switch]$Pull,
    [switch]$BuildOnly
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsDir = Join-Path $RepoRoot "skills"
$DistDir = Join-Path $RepoRoot "dist"
$ExportsDir = Join-Path $RepoRoot "exports\chatgpt"

if ($Pull) {
    Write-Host "[1/3] Pulling latest changes from Git..." -ForegroundColor Cyan
    Push-Location $RepoRoot
    try {
        git pull --ff-only
    } finally {
        Pop-Location
    }
}

if (-not (Test-Path $SkillsDir)) {
    throw "Skills directory not found: $SkillsDir"
}

New-Item -ItemType Directory -Force -Path $DistDir, $ExportsDir | Out-Null
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$SkillFolders = Get-ChildItem -Path $SkillsDir -Directory | Where-Object {
    Test-Path (Join-Path $_.FullName "SKILL.md")
}

Write-Host "[Build] Packaging ChatGPT ZIP archives and single-file Markdown exports..." -ForegroundColor Cyan
foreach ($skill in $SkillFolders) {
    $name = $skill.Name
    $skillPath = $skill.FullName

    # 1. Build cross-platform ZIP with forward-slash entry names (for ChatGPT native Skills upload)
    $zipPath = Join-Path $DistDir "$name.zip"
    if (Test-Path $zipPath) { Remove-Item -Force $zipPath }

    $zip = [System.IO.Compression.ZipFile]::Open($zipPath, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        $files = Get-ChildItem -Path $skillPath -Recurse -File | Sort-Object FullName
        foreach ($file in $files) {
            $relPath = $file.FullName.Substring($skillPath.Length + 1).Replace('\', '/')
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $zip,
                $file.FullName,
                $relPath,
                [System.IO.Compression.CompressionLevel]::Optimal
            ) | Out-Null
        }
    } finally {
        $zip.Dispose()
    }

    # 2. Build consolidated single-file Markdown (for ChatGPT Projects / Custom GPT Knowledge)
    $sb = New-Object System.Text.StringBuilder
    $skillMd = [System.IO.File]::ReadAllText((Join-Path $skillPath "SKILL.md"), [System.Text.Encoding]::UTF8)
    [void]$sb.AppendLine("<!-- Auto-generated from skills/$name for ChatGPT Projects / Custom GPT -->")
    [void]$sb.AppendLine($skillMd.TrimEnd())

    $refDir = Join-Path $skillPath "references"
    if (Test-Path $refDir) {
        $refFiles = Get-ChildItem -Path $refDir -Filter "*.md" -File | Sort-Object Name
        foreach ($ref in $refFiles) {
            $refContent = [System.IO.File]::ReadAllText($ref.FullName, [System.Text.Encoding]::UTF8)
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("---")
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("<!-- Reference: references/$($ref.Name) -->")
            [void]$sb.AppendLine($refContent.TrimEnd())
        }
    }

    $exportPath = Join-Path $ExportsDir "$name.md"
    [System.IO.File]::WriteAllText($exportPath, $sb.ToString(), $Utf8NoBom)
    Write-Host "  - Built dist\$name.zip and exports\chatgpt\$name.md"
}

if ($BuildOnly) {
    Write-Host "Done (build only)." -ForegroundColor Green
    exit 0
}

# 3. Sync skills to local Antigravity and Codex / Agent Skills global directories
$Targets = @(
    @{ Label = "Antigravity"; Path = Join-Path $env:USERPROFILE ".gemini\config\skills" },
    @{ Label = "Codex";       Path = Join-Path $env:USERPROFILE ".codex\skills" },
    @{ Label = "AgentSkills"; Path = Join-Path $env:USERPROFILE ".agents\skills" }
)

Write-Host "[Sync] Updating local skill directories..." -ForegroundColor Cyan
foreach ($target in $Targets) {
    New-Item -ItemType Directory -Force -Path $target.Path | Out-Null
    foreach ($skill in $SkillFolders) {
        $dest = Join-Path $target.Path $skill.Name
        if (Test-Path $dest) {
            Remove-Item -Path $dest -Recurse -Force
        }
        Copy-Item -Path $skill.FullName -Destination $dest -Recurse -Force
    }
    Write-Host "  - Synced $($SkillFolders.Count) skills to $($target.Label): $($target.Path)"
}

Write-Host "All done! Antigravity, Codex, and ChatGPT packages are up to date." -ForegroundColor Green
