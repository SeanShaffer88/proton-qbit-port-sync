#requires -Version 5.1
<#
.SYNOPSIS
Checks an explicitly supplied Proton log excerpt without running the watcher.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$LogPath,
    [datetimeoffset]$Now = [datetimeoffset]::UtcNow,
    [ValidateRange(1, 86400)][int]$MaxAgeSeconds = 90
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'PortSync.psm1')
if ($LogPath -match '(?:^|::)[\\/]{2}') {
    throw 'Use a local log excerpt, not a network path.'
}
$file = Get-Item -LiteralPath $LogPath
if ($file -isnot [IO.FileInfo] -or $file.FullName -match '^[\\/]{2}') {
    throw 'Supply the path to a saved local log excerpt.'
}
$port = Get-ProtonForwardedPort -Lines (Get-Content -LiteralPath $file.FullName -Tail 500) -Now $Now -MaxAgeSeconds $MaxAgeSeconds
[ordered]@{
    schemaVersion = 1
    usable = ($null -ne $port)
    forwardedPort = $port
} | ConvertTo-Json -Compress
