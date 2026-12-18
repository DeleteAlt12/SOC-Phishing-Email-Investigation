[CmdletBinding()]
param(
    [string]$SamplePath = (Join-Path $PSScriptRoot '../evidence/sample-email.eml'),
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '../evidence')
)
$ErrorActionPreference = 'Stop'
$raw = Get-Content -Raw -LiteralPath $SamplePath
$parts = $raw -split '\r?\n\r?\n', 2
if ($parts.Count -ne 2) { throw 'Expected headers and a plain-text body.' }
$headers = $parts[0] -replace '\r?\n[ \t]+', ' '
$body = $parts[1]
function Header([string]$Name) {
    $m = [regex]::Match($headers, '(?im)^' + [regex]::Escape($Name) + ':\s*(.+)$')
    if (-not $m.Success) { throw "Missing header: $Name" }
    return $m.Groups[1].Value.Trim()
}
function Defang([string]$Value) {
    return ($Value -replace '^https://','hxxps://' -replace '\.','[.]' -replace '@','[@]')
}
function EmailAddress([string]$Value) {
    $m = [regex]::Match($Value, '[\w.+-]+@[\w.-]+')
    if (-not $m.Success) { throw 'Expected email address.' }
    return $m.Value
}
$sender = EmailAddress (Header 'From')
$reply = EmailAddress (Header 'Reply-To')
$return = EmailAddress (Header 'Return-Path')
$auth = Header 'Authentication-Results'
$received = Header 'Received'
$ip = [regex]::Match($received,'\[(\d{1,3}(?:\.\d{1,3}){3})\]').Groups[1].Value
$url = [regex]::Match($body, 'https?://[^\s<>]+').Value
if (-not $ip -or -not $url) { throw 'Expected source IP and URL in this lab fixture.' }
$destination = ([uri]$url).Host
$hash = (Get-FileHash -LiteralPath $SamplePath -Algorithm SHA256).Hash.ToLowerInvariant()
$spf = [regex]::Match($auth,'\bspf=(\w+)').Groups[1].Value
$dkim = [regex]::Match($auth,'\bdkim=(\w+)').Groups[1].Value
$dmarc = [regex]::Match($auth,'\bdmarc=(\w+)').Groups[1].Value
$urgency = $body -match '30 minutes'
$credentialRequest = $body -match 'verify your credentials'
$rows = @(
    [pscustomobject]@{Type='Sender email';Indicator=(Defang $sender);Source='From';Context='Visible sender';Status='Synthetic'}
    [pscustomobject]@{Type='Sender domain';Indicator=(Defang ($sender.Split('@')[1]));Source='From';Context='Impersonation context';Status='Synthetic'}
    [pscustomobject]@{Type='Reply-To email';Indicator=(Defang $reply);Source='Reply-To';Context='Different reply domain';Status='Synthetic'}
    [pscustomobject]@{Type='Envelope sender';Indicator=(Defang $return);Source='Return-Path';Context='Simulated bounce address';Status='Synthetic'}
    [pscustomobject]@{Type='IPv4';Indicator=(Defang $ip);Source='Received';Context='RFC 5737 documentation IP';Status='Synthetic'}
    [pscustomobject]@{Type='URL';Indicator=(Defang $url);Source='Body';Context='Unvisited credential lure';Status='Synthetic'}
    [pscustomobject]@{Type='Destination domain';Indicator=(Defang $destination);Source='Body';Context='Reserved training domain';Status='Synthetic'}
)
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
$report = @(
    'PHISH-001 | OFFLINE STATIC ANALYSIS'
    'Synthetic sample - no live network activity'
    ''
    "Sample: $(Split-Path $SamplePath -Leaf)"
    "SHA-256: $hash"
    "Subject: $(Header 'Subject')"
    "Sender: $(Defang $sender)"
    "Reply-To: $(Defang $reply)"
    "Return-Path: $(Defang $return)"
    "Source IP: $(Defang $ip)"
    "URL: $(Defang $url)"
    ''
    'Authentication results (from synthetic header, not independently validated):'
    "  SPF:   $spf"
    "  DKIM:  $dkim"
    "  DMARC: $dmarc"
    ''
    "30-minute urgency found: $urgency"
    "Credential request found: $credentialRequest"
    "IOC entries extracted: $($rows.Count)"
    'External requests: 0'
    'User interaction: Unknown'
    'Compromise: Not established'
)
$report | Set-Content -LiteralPath (Join-Path $OutputDirectory 'analysis-output.txt') -Encoding utf8
$rows | Export-Csv -LiteralPath (Join-Path $OutputDirectory 'iocs.csv') -Encoding utf8
$report
