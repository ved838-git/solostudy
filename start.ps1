param(
    [switch]$RebuildWeb,
    [switch]$NoBrowser
)

$ErrorActionPreference = 'Stop'

# Ensure Flutter, Dart, and Serverpod CLI are on PATH
$extraPaths = @(
    'C:\src\flutter\bin',
    "$env:LOCALAPPDATA\Pub\Cache\bin"
)
foreach ($p in $extraPaths) {
    if ((Test-Path $p) -and ($env:Path -notlike "*$p*")) {
        $env:Path = "$p;$env:Path"
    }
}

$rootDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$serverDir = Join-Path $rootDir 'solostudy\solostudy_server'
$webIndex = Join-Path $serverDir 'web\app\index.html'

if (-not (Test-Path $serverDir)) {
    Write-Error "Serverpod directory not found at $serverDir"
    exit 1
}

Set-Location $serverDir

if ($RebuildWeb -or -not (Test-Path $webIndex)) {
    Write-Host '[1/2] Building Flutter Web bundle into solostudy_server/web/app...' -ForegroundColor Cyan
    serverpod run flutter_build
    if ($LASTEXITCODE -ne 0) {
        Write-Error 'Flutter Web build failed.'
        exit $LASTEXITCODE
    }
}

Write-Host '[2/2] Starting CalmStudy AI Serverpod server (http://localhost:8082)...' -ForegroundColor Green
Write-Host '      Note: http://localhost:8082 is a secure browser context so webcam Focus Guard works locally.' -ForegroundColor DarkGray
Write-Host '      Press Ctrl+C to stop the server.' -ForegroundColor DarkGray
Write-Host ''

if (-not $NoBrowser) {
    # Open the browser automatically once /api/health responds
    Start-Job -ScriptBlock {
        for ($i = 0; $i -lt 45; $i++) {
            Start-Sleep -Seconds 1
            try {
                $r = Invoke-RestMethod -Uri 'http://localhost:8082/api/health' -TimeoutSec 2
                if ($r.status -eq 'ok') {
                    Start-Process 'http://localhost:8082'
                    break
                }
            } catch {}
        }
    } | Out-Null
}

dart bin/main.dart --apply-migrations
