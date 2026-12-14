param([switch]$NodePathOnly)

$ErrorActionPreference = 'Stop'
# A caller using PowerShell 7 may pass a module path that omits Windows PowerShell's built-ins.
# This only changes this launcher process, never the user's saved environment.
$env:PSModulePath = (Join-Path $PSHOME 'Modules') + ';' + $env:PSModulePath
Import-Module (Join-Path $PSHOME 'Modules\Microsoft.PowerShell.Utility\Microsoft.PowerShell.Utility.psd1')

# Official Node.js LTS archive checksums, pinned with the app (2026-11-13).
# https://nodejs.org/dist/v22.23.5/SHASUMS256.txt
$script:NodeVersion = '22.23.5'
$script:NodeHashes = @{
    x64 = '4a191082e9706866830379d577d2cc8a50c776fcd9436a8d061b063ed0d9a0e3'
    arm64 = 'c1856817f611738c77534efbff8a5a17990593eab24046bc8d2c23a77a160d13'
}

function Test-NodeRuntime([string]$NodePath) {
    if (-not (Test-Path -LiteralPath $NodePath -PathType Leaf)) { return $false }
    if (-not (Test-Path -LiteralPath (Join-Path (Split-Path $NodePath) 'node_modules/npm/bin/npm-cli.js'))) { return $false }
    try {
        $version = & $NodePath --version 2>$null
        if ($LASTEXITCODE -ne 0 -or $version -notmatch '^v(22|24|26)\.(\d+)\.(\d+)$') { return $false }
        return [version]$version.TrimStart('v') -ge [version]'22.19.0'
    } catch { return $false }
}

function Assert-ArchiveHash([string]$Path, [string]$Expected) {
    if ((Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash -ne $Expected) {
        throw 'Node.js download verification failed. The archive was not installed. Check your connection and run the batch again.'
    }
}

function Assert-RuntimeChild([string]$Path, [string]$RuntimeRoot) {
    $resolvedRoot = [IO.Path]::GetFullPath($RuntimeRoot).TrimEnd('\') + '\'
    $resolvedTarget = [IO.Path]::GetFullPath($Path)
    if (-not $resolvedTarget.StartsWith($resolvedRoot, [StringComparison]::OrdinalIgnoreCase)) { throw 'Unsafe runtime cleanup path.' }
    if ((Get-Item -LiteralPath $RuntimeRoot).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'The runtime folder must not be a linked folder.' }
}

function Get-LocalNode([string]$RuntimeRoot) {
    $architecture = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
    $arch = switch ($architecture) { 'ARM64' { 'arm64' } 'X64' { 'x64' } default { throw 'This launcher requires 64-bit Windows (x64 or ARM64).' } }
    $name = "node-v$script:NodeVersion-win-$arch"
    $runtimeDir = Join-Path $RuntimeRoot $name
    $localNode = Join-Path $runtimeDir 'node.exe'
    if (Test-NodeRuntime $localNode) { return $localNode }

    $installedNode = Get-Command node.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($installedNode -and (Test-NodeRuntime $installedNode.Source)) { return $installedNode.Source }

    Write-Host 'Preparing the verified Windows Node.js runtime for this user...'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $staging = Join-Path $RuntimeRoot ('.download-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $staging | Out-Null
    try {
        $archive = Join-Path $staging "$name.zip"
        $ProgressPreference = 'SilentlyContinue'
        Invoke-WebRequest -UseBasicParsing -Uri "https://nodejs.org/dist/v$script:NodeVersion/$name.zip" -OutFile $archive -TimeoutSec 180
        Assert-ArchiveHash $archive $script:NodeHashes[$arch]
        Expand-Archive -LiteralPath $archive -DestinationPath $staging
        $unpacked = Join-Path $staging $name
        if (-not (Test-NodeRuntime (Join-Path $unpacked 'node.exe'))) { throw 'The downloaded Node.js runtime could not start.' }
        Assert-RuntimeChild $runtimeDir $RuntimeRoot
        if (Test-Path -LiteralPath $runtimeDir) { Remove-Item -LiteralPath $runtimeDir -Recurse -Force }
        Assert-RuntimeChild $unpacked $RuntimeRoot
        Move-Item -LiteralPath $unpacked -Destination $runtimeDir
    } finally {
        Assert-RuntimeChild $staging $RuntimeRoot
        if (Test-Path -LiteralPath $staging) { Remove-Item -LiteralPath $staging -Recurse -Force }
    }
    return $localNode
}


function Enter-SetupLock([string]$Path) {
    $deadline = [DateTime]::UtcNow.AddMinutes(15)
    do {
        try { return [IO.File]::Open($Path, 'OpenOrCreate', 'ReadWrite', 'None') }
        catch [IO.IOException] {
            if ([DateTime]::UtcNow -ge $deadline) { throw }
            Start-Sleep -Milliseconds 400
        }
    } while ($true)
}

function Install-LockedDependencies([string]$Directory) {
    $lockfile = Join-Path $Directory 'package-lock.json'
    $identity = (Get-FileHash -LiteralPath $lockfile -Algorithm SHA256).Hash + ':' + $nodeVersion
    $marker = Join-Path $Directory 'node_modules/.furu-windows-install'
    Push-Location -LiteralPath $Directory
    try {
        if ((Test-Path -LiteralPath $marker) -and (Get-Content -Raw -LiteralPath $marker).Trim() -eq $identity) {
            & $node $npm ls --depth=0 --json *> $null
            if ($LASTEXITCODE -eq 0) { return }
        }
        Write-Host ('Preparing dependencies in ' + $Directory)
        & $node $npm ci --no-audit --no-fund
        if ($LASTEXITCODE -ne 0) { throw "Dependency installation failed in $Directory." }
        Set-Content -LiteralPath $marker -Value $identity -Encoding ascii
    } finally { Pop-Location }
}

function Initialize-McpBuild([string]$AppRoot, [string]$NodePath, [string]$NpmCli) {
    $verify = "import {verifyMcpBuild} from './mcp/build.mjs'; import {app} from './mcp/app.mjs'; await verifyMcpBuild(process.cwd(), app).catch(() => { process.exitCode = 1; });"
    if (Test-Path -LiteralPath (Join-Path $AppRoot 'dist/furu-mcp-build.json') -PathType Leaf) {
        & $NodePath --input-type=module -e $verify
        if ($LASTEXITCODE -eq 0) { return }
    }
    Write-Host 'Preparing the local build for MCP.'
    & $NodePath (Join-Path $AppRoot 'node_modules/vite/bin/vite.js') build
    if ($LASTEXITCODE -ne 0) { throw 'The local MCP build failed.' }
    & $NodePath $NpmCli run postbuild --if-present
    if ($LASTEXITCODE -ne 0) { throw 'The local build checks failed.' }
    & $NodePath --input-type=module -e $verify
    if ($LASTEXITCODE -ne 0) { throw 'The local MCP build could not be verified.' }
}

$root = Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $root
try {
    $runtime = Join-Path $env:LOCALAPPDATA 'FURU-Apps\Node'
    New-Item -ItemType Directory -Force -Path $runtime | Out-Null
    $lock = Enter-SetupLock (Join-Path $runtime 'node-install.lock')
    try { $node = Get-LocalNode $runtime } finally { $lock.Dispose() }
    if ($NodePathOnly) { return $node }
    . (Join-Path $PSScriptRoot 'reopen-local.ps1')
    $localUrl = 'http://127.0.0.1:5174/'
    $standardLaunch = $args -notcontains '--mcp'
    if ($standardLaunch -and (Open-RunningLocalApp $root $node 'ai-voice-comic-maker' $localUrl)) { exit 0 }
    $bin = Split-Path $node
    $env:Path = $bin + ';' + $env:Path
    $npm = Join-Path $bin 'node_modules\npm\bin\npm-cli.js'
    $nodeVersion = & $node -p "process.version+'/'+process.arch"
    $hash = [Security.Cryptography.SHA256]::Create()
    try { $key = [BitConverter]::ToString($hash.ComputeHash([Text.Encoding]::UTF8.GetBytes($root.ToLowerInvariant()))).Replace('-','') } finally { $hash.Dispose() }
    $lock = Enter-SetupLock (Join-Path $runtime ($key + '.lock'))
    try {
        Install-LockedDependencies $root
        Install-LockedDependencies (Join-Path $root 'mcp')
        Write-Host 'Preparing the browser for local MP4 rendering.'
        $verifyBrowser = @'
import { existsSync } from 'node:fs';
import { ensureBrowser } from '@remotion/renderer';
const browser = await ensureBrowser();
if (!browser.path || !existsSync(browser.path)) {
  throw new Error('Remotion did not provide a usable Chrome Headless Shell.');
}
'@
        & $node --input-type=module -e $verifyBrowser
        if ($LASTEXITCODE -ne 0) { throw 'The MP4 rendering browser could not be prepared. Check the connection and run the batch again.' }
        Initialize-McpBuild $root $node $npm
    } finally { $lock.Dispose() }
    if ($standardLaunch -and (Open-RunningLocalApp $root $node 'ai-voice-comic-maker' $localUrl)) { exit 0 }
    & (Join-Path $PSScriptRoot 'start-voice-comic.cmd') @args
    $launchExit = $LASTEXITCODE
    if ($launchExit -ne 0 -and $standardLaunch -and (Open-RunningLocalApp $root $node 'ai-voice-comic-maker' $localUrl)) { exit 0 }
    exit $launchExit
} catch {
    [Console]::Error.WriteLine($_.Exception.Message)
    exit 1
}
