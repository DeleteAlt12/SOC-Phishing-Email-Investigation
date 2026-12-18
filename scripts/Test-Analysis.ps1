$ErrorActionPreference = 'Stop'
$root = Join-Path $PSScriptRoot '..'
$sample = Join-Path $root 'evidence/sample-email.eml'
$out = Join-Path $root 'evidence/analysis-output.txt'
$csv = Join-Path $root 'evidence/iocs.csv'
& (Join-Path $PSScriptRoot 'Analyze-Phishing.ps1') | Out-Null
$data = Get-Content -Raw -LiteralPath $out
$hash = (Get-FileHash -LiteralPath $sample -Algorithm SHA256).Hash.ToLowerInvariant()
$checks = @(
    $data.Contains("SHA-256: $hash")
    $data.Contains('SPF:   fail')
    $data.Contains('DKIM:  none')
    $data.Contains('DMARC: fail')
    $data.Contains('hxxps://login-review[.]example/verify')
    $data.Contains('30-minute urgency found: True')
    $data.Contains('Credential request found: True')
    $data.Contains('External requests: 0')
    ((Import-Csv -LiteralPath $csv).Count -eq 7)
    ((Import-Csv -LiteralPath $csv | Where-Object Status -ne 'Synthetic').Count -eq 0)
)
if ($checks -contains $false) { throw 'One or more verification checks failed.' }
"PASS: $($checks.Count)/$($checks.Count) checks"
