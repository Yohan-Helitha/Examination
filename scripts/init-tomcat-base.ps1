param(
  [Parameter(Mandatory=$true)]
  [string]$TomcatHome,

  [Parameter(Mandatory=$false)]
  [string]$BaseDir,

  [Parameter(Mandatory=$false)]
  [int]$HttpPort = 8081,

  [Parameter(Mandatory=$false)]
  [int]$ShutdownPort = 8006,

  [Parameter(Mandatory=$false)]
  [int]$AjpPort = 8010
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Normalize-TomcatHome([string]$path) {
  $full = (Resolve-Path -Path $path).Path
  if ($full.TrimEnd('\\') -match '(?i)\\bin$') {
    return (Split-Path -Parent $full)
  }
  return $full
}

$tomcatHomeNormalized = Normalize-TomcatHome $TomcatHome

$workspaceRoot = (Resolve-Path -Path (Join-Path $PSScriptRoot '..')).Path
if (-not $BaseDir -or $BaseDir.Trim().Length -eq 0) {
  $BaseDir = Join-Path $workspaceRoot '.tomcat-base'
}

$baseDirResolved = $BaseDir
New-Item -ItemType Directory -Force -Path $baseDirResolved | Out-Null

$confSrc = Join-Path $tomcatHomeNormalized 'conf'
$confDst = Join-Path $baseDirResolved 'conf'

if (!(Test-Path $confSrc)) { throw "Tomcat conf folder not found: $confSrc" }

# Create standard base dirs
foreach ($dir in @('conf','logs','webapps','temp','work')) {
  New-Item -ItemType Directory -Force -Path (Join-Path $baseDirResolved $dir) | Out-Null
}

# Copy conf if missing (keeps local edits on re-run)
if (!(Test-Path (Join-Path $confDst 'server.xml'))) {
  Copy-Item -Path (Join-Path $confSrc '*') -Destination $confDst -Recurse -Force
}

$serverXmlPath = Join-Path $confDst 'server.xml'
if (!(Test-Path $serverXmlPath)) { throw "server.xml not found at: $serverXmlPath" }

[xml]$xml = Get-Content -Path $serverXmlPath -Raw

# Update shutdown port
if ($xml.Server -and $xml.Server.port) {
  $xml.Server.port = "$ShutdownPort"
}

# Update connector ports
$connectors = @()
try {
  $connectors = $xml.SelectNodes('//Connector')
} catch {
  $connectors = @()
}

foreach ($c in $connectors) {
  $protocol = $c.GetAttribute('protocol')
  $port = $c.GetAttribute('port')

  # HTTP connector: protocol may be missing or HTTP/1.1
  # Only adjust typical dev ports (8080-8090) to avoid changing SSL (8443) etc.
  if (($protocol -eq '' -or $protocol -match 'HTTP') -and $port -match '^808[0-9]$') {
    $c.SetAttribute('port', "$HttpPort") | Out-Null
  }

  # AJP connector
  if (($protocol -match 'AJP' -or $c.GetAttribute('protocol') -match 'AJP') -and $port -match '^8009$') {
    $c.SetAttribute('port', "$AjpPort") | Out-Null
  }
}

$xml.Save($serverXmlPath)

Write-Host "CATALINA_HOME: $tomcatHomeNormalized"
Write-Host "CATALINA_BASE: $baseDirResolved"
Write-Host "HTTP port: $HttpPort (was 808x)"
Write-Host "Shutdown port: $ShutdownPort (was 8005)"
Write-Host "AJP port: $AjpPort (was 8009)"