# Structural checks (Windows PowerShell 5.1+ / PowerShell 7). POSIX equivalent: scripts/check.sh
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
$script:fail = 0
function Bad($m) { Write-Error "FAIL $m" -ErrorAction Continue; $script:fail = 1 }
function Text($p) { (Get-Content -Raw -Path $p) -replace "`r`n", "`n" }

Get-ChildItem schemas -Filter *.json | ForEach-Object {
  try { Get-Content -Raw $_.FullName | ConvertFrom-Json | Out-Null } catch { Bad "$($_.Name): invalid JSON" }
}
$skill = Text 'SKILL.md'
if (-not $skill.StartsWith("---`n")) { Bad 'SKILL.md: missing front matter' }
if ($skill -notmatch '(?m)^name: [a-z0-9-]+$') { Bad 'SKILL.md: name must be lowercase letters, digits, hyphens' }
if ($skill -notmatch '(?m)^description: ') { Bad 'SKILL.md: missing description' }
if (($skill -split "`n").Count -gt 501) { Bad 'SKILL.md: over 500 lines' }
$agents = Get-ChildItem agents -Filter *.md
foreach ($f in $agents) {
  $b = $f.BaseName; $t = Text $f.FullName
  if ($t -notmatch "(?m)^name: $([regex]::Escape($b))$") { Bad "agents/$($f.Name): name must match filename" }
  if ($t -notmatch '(?m)^description: ') { Bad "agents/$($f.Name): missing description" }
  if (-not $skill.Contains("``$b``")) { Bad "agents/$($f.Name): not referenced from SKILL.md" }
}
[regex]::Matches($skill, '`((?:references|schemas|templates|agents|scripts)/[^`<>*\s]+)`') | ForEach-Object {
  if (-not (Test-Path $_.Groups[1].Value)) { Bad "SKILL.md references missing path $($_.Groups[1].Value)" }
}
Get-ChildItem evals -Directory | ForEach-Object {
  foreach ($need in 'prompt.md', 'case.yaml') { if (-not (Test-Path (Join-Path $_.FullName $need))) { Bad "evals/$($_.Name): missing $need" } }
  if (-not (Get-ChildItem (Join-Path $_.FullName graders) -Filter *.md -ErrorAction SilentlyContinue)) { Bad "evals/$($_.Name): needs at least one grader" }
}
# Semantic Versioning 2.0.0: package.json version and every released CHANGELOG heading
$semver = '^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-((0|[1-9][0-9]*|[0-9]*[A-Za-z-][0-9A-Za-z-]*)(\.(0|[1-9][0-9]*|[0-9]*[A-Za-z-][0-9A-Za-z-]*))*))?(\+[0-9A-Za-z-]+(\.[0-9A-Za-z-]+)*)?$'
$v = (Get-Content -Raw package.json | ConvertFrom-Json).version
if ($v -notmatch $semver) { Bad "package.json: version '$v' is not SemVer 2.0.0" }
foreach ($m in [regex]::Matches((Get-Content -Raw CHANGELOG.md), '(?m)^## \[([^\]]+)\]')) {
  $v = $m.Groups[1].Value
  if ($v -ne 'Unreleased' -and $v -notmatch $semver) { Bad "CHANGELOG.md: '$v' is not SemVer 2.0.0" }
}
if ($script:fail -eq 0) { Write-Output "ok: SKILL.md, $($agents.Count) agents, schemas, eval cases" }
exit $script:fail
