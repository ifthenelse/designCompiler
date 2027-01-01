# Install for Claude Code (Windows): .\scripts\install.ps1 [-Copy]. POSIX: install.sh
param([switch]$Copy)
$src = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$skills = Join-Path $HOME '.claude/skills'
$dest = Join-Path $skills 'design-compiler'
New-Item -ItemType Directory -Force $skills | Out-Null
if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
# A junction needs no admin rights, unlike a symlink.
if ($Copy) { Copy-Item -Recurse $src $dest; Remove-Item -Recurse -Force (Join-Path $dest '.git') -ErrorAction SilentlyContinue }
else { New-Item -ItemType Junction -Path $dest -Target $src | Out-Null }
Write-Output "installed: $dest"
