# .\eval.ps1        deterministic tests.  .\eval.ps1 -Llm   model-judged cases (billed). POSIX: eval.sh
param([switch]$Llm)
Set-Location (Join-Path $PSScriptRoot '..')
if ($Llm) { & claude plugin eval . --allow-tools 'Write,Edit,Bash' --trust-plugin --scaffold --model claude-haiku-5-5 --judge-model claude-haiku-5-5 --runs 1 --ablation none --max-cost-usd 0.30; exit $LASTEXITCODE }
$failed = 0
function T($ok, $name) { if ($ok) { "PASS $name" } else { "FAIL $name"; $script:failed = 1 } }
function Valid($p) { try { & "$PSScriptRoot/validate-dna.ps1" $p *> $null; $? } catch { $false } }
T (Valid 'tests/fixtures/dna-valid.json') 'valid DNA fixture passes'
T (-not (Valid 'tests/fixtures/dna-invalid.json')) 'invalid DNA fixture is rejected'
$tr = Get-Content -Raw evals/triggers.json | ConvertFrom-Json
T (($tr | Where-Object should_trigger) -and ($tr | Where-Object { -not $_.should_trigger })) 'trigger set has positives and negatives'
T ((Get-ChildItem evals -Directory).Count -ge 5) 'at least 5 eval cases'
exit $failed
