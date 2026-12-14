function Open-RunningLocalApp([string]$Root, [string]$Node, [string]$App, [string]$DevelopmentUrl, [bool]$OpenBrowser = $true) {
    $probe = Join-Path $Root 'scripts/reopen-local.mjs'
    $address = (& $Node $probe $DevelopmentUrl $App | Out-String).Trim()
    if ($address -ne $DevelopmentUrl) {
        $dependencies = Join-Path $Root 'mcp/node_modules/@modelcontextprotocol/server'
        if (!(Test-Path -LiteralPath $dependencies -PathType Container)) { return $false }
        $server = Join-Path $Root 'mcp/server.mjs'
        $address = (& $Node $server --running-url | Out-String).Trim()
        if ($LASTEXITCODE -ne 0 -or $address -notmatch '^http://127\.0\.0\.1:\d+/[a-zA-Z0-9/-]*$') { return $false }
    }
    Write-Host ('Reopening the running application at ' + $address)
    if ($OpenBrowser -and $env:BROWSER -ne 'none') { Start-Process -FilePath $address }
    return $true
}
