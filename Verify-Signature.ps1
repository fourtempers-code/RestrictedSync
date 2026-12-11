[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Package,
    [Parameter(Mandatory)] [string] $PublisherFingerprint,
    [string] $PublicKey = (Join-Path $PSScriptRoot 'publisher-key.xml')
)

$ErrorActionPreference = 'Stop'
if ($PublisherFingerprint -notmatch '\A[0-9a-fA-F]{64}\z' -or
    (Get-FileHash -Algorithm SHA256 -LiteralPath $PublicKey).Hash -ine $PublisherFingerprint) {
    throw 'The public key does not match the fingerprint from the trusted Restricted channel.'
}
$zip = (Resolve-Path -LiteralPath $Package).Path
$manifest = "$zip.manifest"
$signature = "$manifest.sig"
if ((Get-Item -LiteralPath $manifest).Length -gt 4096 -or (Get-Item -LiteralPath $signature).Length -gt 1024 -or
    (Get-Item -LiteralPath $zip).Length -gt 16MB) { throw 'Unexpected release file size.' }
$bytes = [IO.File]::ReadAllBytes($manifest)
$lines = [Text.Encoding]::ASCII.GetString($bytes).Split([char]10)
$name = [IO.Path]::GetFileName($zip)
if ($lines.Length -ne 7 -or $lines[0] -cne 'RestrictedSync-Release-v1' -or
    $lines[1] -cne 'repository=fourtempers-code/RestrictedSync' -or
    $lines[2] -cnotmatch '\Aversion=([0-9]+\.[0-9]+\.[0-9]+(?:-(?:alpha|beta|rc)\.[0-9]+)?)\z') {
    throw 'Invalid Restricted Sync release manifest.'
}
$version = $Matches[1]
if ($name -cne "RestrictedSync-Windows-$version.zip" -or $lines[3] -cne "asset=$name" -or
    $lines[4] -cnotmatch '\Asha256=[0-9a-f]{64}\z' -or $lines[5] -cnotmatch '\Aexecutable-sha256=[0-9a-f]{64}\z' -or
    $lines[6].Length -ne 0) { throw 'The manifest does not describe this exact package.' }
$rsa = [Security.Cryptography.RSA]::Create()
try {
    $rsa.FromXmlString([IO.File]::ReadAllText((Resolve-Path -LiteralPath $PublicKey).Path))
    if ($rsa.KeySize -lt 3072 -or -not $rsa.VerifyData($bytes, [IO.File]::ReadAllBytes($signature),
        [Security.Cryptography.HashAlgorithmName]::SHA256, [Security.Cryptography.RSASignaturePadding]::Pkcs1)) {
        throw 'The publisher signature did not verify.'
    }
} finally { $rsa.Dispose() }
if ((Get-FileHash -Algorithm SHA256 -LiteralPath $zip).Hash -ine $lines[4].Substring(7)) {
    throw 'The downloaded ZIP differs from the signed digest.'
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::OpenRead($zip)
try {
    $files = @($archive.Entries | ForEach-Object FullName | Sort-Object)
    if (($files -join '|') -cne 'README.md|Restricted Sync.exe') { throw 'Unexpected package contents.' }
    $entry = $archive.GetEntry('Restricted Sync.exe')
    if ($entry.Length -gt 24MB) { throw 'Unexpected executable size.' }
    $stream = $entry.Open()
    try {
        if ((Get-FileHash -Algorithm SHA256 -InputStream $stream).Hash -ine $lines[5].Substring(18)) {
            throw 'The executable differs from the signed digest.'
        }
    } finally { $stream.Dispose() }
} finally { $archive.Dispose() }
Write-Output "Verified Restricted Sync $version, its publisher signature, and both signed SHA-256 digests."
