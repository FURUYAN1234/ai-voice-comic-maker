param([string]$Codex, [string]$Id, [string]$Node, [string]$Entry)
$ErrorActionPreference = 'Stop'
$launch = New-Object Diagnostics.ProcessStartInfo
$launch.UseShellExecute = $false
$launch.CreateNoWindow = $true
$launch.RedirectStandardInput = $true
$launch.RedirectStandardOutput = $true
$launch.StandardOutputEncoding = [Text.UTF8Encoding]::new($false)
if ([IO.Path]::GetExtension($Codex) -in @('.cmd', '.bat')) {
    $launch.FileName = $env:ComSpec
    $launch.EnvironmentVariables['FURU_CODEX_COMMAND'] = $Codex
    $launch.Arguments = '/d /v:off /s /c ""%FURU_CODEX_COMMAND%" app-server"'
} else {
    $launch.FileName = $Codex
    $launch.Arguments = 'app-server'
}
$child = [Diagnostics.Process]::Start($launch)
$writer = [IO.StreamWriter]::new($child.StandardInput.BaseStream, [Text.UTF8Encoding]::new($false))
$writer.AutoFlush = $true

function Send-CodexRequest([int]$Number, [string]$Method, [hashtable]$Parameters) {
    $writer.WriteLine((@{ id=$Number; method=$Method; params=$Parameters } | ConvertTo-Json -Compress -Depth 8))
    do {
        $read = $child.StandardOutput.ReadLineAsync()
        if (!$read.Wait(60000)) { throw ('Codex did not answer ' + $Method + '.') }
        $line = $read.Result
        if ($null -eq $line) { throw 'Codex stopped before saving the registration.' }
        $reply = $line | ConvertFrom-Json
    } until ($null -ne $reply.id -and $reply.id -eq $Number)
    if ($reply.error) { throw ('Codex could not complete ' + $Method + ': ' + $reply.error.message) }
    return $reply.result
}

try {
    $null = Send-CodexRequest 1 'initialize' @{ clientInfo=@{ name='furu-app-launcher'; version='1' } }
    $writer.WriteLine('{"method":"initialized"}')
    $settings = Send-CodexRequest 2 'config/read' @{ includeLayers=$false }
    $servers = $settings.config.mcp_servers
    $server = if ($null -ne $servers) { $servers.PSObject.Properties[$Id].Value }
    $prefix = 'mcp_servers.' + $Id
    $edits = @(
        @{ keyPath=($prefix + '.command'); value=$Node; mergeStrategy='replace' }
        @{ keyPath=($prefix + '.args'); value=@($Entry); mergeStrategy='replace' }
    )
    # Fill absent timeout values for Windows cold startup and long local tool calls.
    if ($null -eq $server.startup_timeout_sec) {
        $edits += @{ keyPath=($prefix + '.startup_timeout_sec'); value=90; mergeStrategy='upsert' }
    }
    if ($null -eq $server.tool_timeout_sec) {
        $edits += @{ keyPath=($prefix + '.tool_timeout_sec'); value=360; mergeStrategy='upsert' }
    }
    $null = Send-CodexRequest 3 'config/batchWrite' @{ edits=$edits }
    Write-Host ('Registered ' + $Id + ' with Codex.')
} finally {
    $writer.Close()
    if (!$child.WaitForExit(5000)) { $child.Kill(); $child.WaitForExit() }
    $child.Dispose()
}
