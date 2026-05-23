param(
  [Parameter(Mandatory=$true)]
  [string]$TomcatHome,

  [Parameter(Mandatory=$false)]
  [string]$BaseDir,

  [Parameter(Mandatory=$false)]
  [string]$ContextRoot = "Online-Examination"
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

$effectiveBase = $tomcatHomeNormalized
if ($BaseDir -and $BaseDir.Trim().Length -gt 0) {
  $effectiveBase = (Resolve-Path -Path $BaseDir).Path
}

$workspaceRoot = (Resolve-Path -Path (Join-Path $PSScriptRoot '..')).Path
$webappSource = Join-Path $workspaceRoot 'src\main\webapp'
$classesSource = Join-Path $workspaceRoot 'build\classes'

if (!(Test-Path $webappSource)) { throw "Webapp source not found: $webappSource" }
if (!(Test-Path $classesSource)) { throw "Classes folder not found: $classesSource (compile the project first, or ensure build/classes exists)" }

$deployRoot = Join-Path $effectiveBase ("webapps\\" + $ContextRoot)
$deployWebInf = Join-Path $deployRoot 'WEB-INF'
$deployClasses = Join-Path $deployWebInf 'classes'
$deployLib = Join-Path $deployWebInf 'lib'

Write-Host "Tomcat home: $tomcatHomeNormalized"
Write-Host "Tomcat base: $effectiveBase"
Write-Host "Deploying to: $deployRoot"

# Ensure destination exists
New-Item -ItemType Directory -Force -Path $deployRoot | Out-Null
New-Item -ItemType Directory -Force -Path $deployClasses | Out-Null
New-Item -ItemType Directory -Force -Path $deployLib | Out-Null

# Copy web content (JSP/CSS/WEB-INF etc)
Copy-Item -Path (Join-Path $webappSource '*') -Destination $deployRoot -Recurse -Force

# Copy compiled classes
Copy-Item -Path (Join-Path $classesSource '*') -Destination $deployClasses -Recurse -Force

# Ensure libs are present (if any)
$sourceLib = Join-Path $webappSource 'WEB-INF\lib'
if (Test-Path $sourceLib) {
  Copy-Item -Path (Join-Path $sourceLib '*') -Destination $deployLib -Recurse -Force
}

Write-Host "Deployment complete."