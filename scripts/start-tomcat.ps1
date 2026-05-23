param(
  [Parameter(Mandatory=$true)]
  [string]$TomcatHome,

  [Parameter(Mandatory=$false)]
  [string]$JavaHome,

  [Parameter(Mandatory=$false)]
  [string]$BaseDir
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
$env:CATALINA_HOME = $tomcatHomeNormalized
if ($BaseDir -and $BaseDir.Trim().Length -gt 0) {
  $env:CATALINA_BASE = (Resolve-Path -Path $BaseDir).Path
} else {
  $env:CATALINA_BASE = $tomcatHomeNormalized
}

if ($JavaHome -and $JavaHome.Trim().Length -gt 0) {
  $javaHomeResolved = (Resolve-Path -Path $JavaHome).Path
  $env:JAVA_HOME = $javaHomeResolved
  $env:JRE_HOME = $javaHomeResolved
  Write-Host "JAVA_HOME: $javaHomeResolved"
}

$bin = Join-Path $tomcatHomeNormalized 'bin'
$catalina = Join-Path $bin 'catalina.bat'

if (!(Test-Path $catalina)) {
  throw "Could not find catalina.bat at: $catalina"
}

Write-Host "Starting Tomcat from: $tomcatHomeNormalized"
& $catalina run