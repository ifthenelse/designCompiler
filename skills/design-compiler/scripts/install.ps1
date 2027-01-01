# Install for Claude Code (Windows): .\scripts\install.ps1 [-Copy]. POSIX: install.sh
param([switch]$Copy)
$ErrorActionPreference = 'Stop'
$src = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$skills = Join-Path $HOME '.claude/skills'
$dest = Join-Path $skills 'design-compiler'
New-Item -ItemType Directory -Force $skills | Out-Null
if (Get-ChildItem -LiteralPath $skills -Force | Where-Object Name -eq 'design-compiler') {
    throw "Installation already exists at $dest. Review and remove it manually before reinstalling."
}
if ($Copy) {
    $paths = @('SKILL.md', 'agents', 'references', 'schemas', 'templates', 'scripts')
    if (Test-Path -LiteralPath (Join-Path $src 'LICENSE') -PathType Leaf) { $paths += 'LICENSE' }
    $sources = $paths | ForEach-Object { Join-Path $src $_ }
    foreach ($path in $sources) {
        $items = @(Get-Item -LiteralPath $path -Force)
        if ($items[0].PSIsContainer) {
            $items += Get-ChildItem -LiteralPath $path -Force -Recurse
        }
        if ($items | Where-Object { $_.Attributes -band [IO.FileAttributes]::ReparsePoint }) {
            throw 'Installation files must not be reparse points.'
        }
    }
    New-Item -ItemType Directory -Path $dest | Out-Null
    Copy-Item -LiteralPath $sources -Destination $dest -Recurse
} else {
    New-Item -ItemType Junction -Path $dest -Target $src | Out-Null
}
Write-Output "Installed at $dest"
