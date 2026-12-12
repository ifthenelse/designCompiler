# Usage: .\validate-dna.ps1 design-dna.json   POSIX equivalent: validate-dna.sh
param([Parameter(Mandatory = $true)][string]$Path)
$d = Get-Content -Raw $Path | ConvertFrom-Json
$ok = ($d.source.name -is [string]) -and ($d.philosophy -is [string]) -and ($null -ne $d.grammar) -and ($null -ne $d.typography) `
  -and ($null -ne $d.palette) -and ($null -ne $d.constraints) -and ($null -ne $d.rules)
if ($ok) { foreach ($p in @($d.palette)) { if (-not ($p.role -and $p.value)) { $ok = $false } } }
if ($ok) { foreach ($r in @($d.rules)) { if (-not ($r.rule -and $r.evidence -in 'observed', 'interpreted')) { $ok = $false } } }
if ($ok) { Write-Output 'valid' } else { Write-Error "invalid: $Path does not match schemas/visual-dna.schema.json"; exit 1 }
