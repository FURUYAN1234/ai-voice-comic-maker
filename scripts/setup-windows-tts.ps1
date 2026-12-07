param(
    [Parameter(Mandatory = $true)][ValidateSet('voicevox', 'supertonic')][string]$Engine,
    [Parameter(Mandatory = $true)][string]$DataDir
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
Import-Module (Join-Path $PSHOME 'Modules\Microsoft.PowerShell.Utility\Microsoft.PowerShell.Utility.psd1')
$manifest = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'windows-tts-runtimes.json') | ConvertFrom-Json
$runtime = $manifest.$Engine
$appData = [IO.Path]::GetFullPath($DataDir).TrimEnd('\')
$downloads = Join-Path $appData 'tts-downloads'
[void][IO.Directory]::CreateDirectory($downloads)

function Get-Artifact($asset) {
    $uri = [Uri]$asset.url
    if ($asset.file -notmatch '^[a-zA-Z0-9_.-]+\.(zip|whl|001)$' -or $asset.sha256 -notmatch '^[a-f0-9]{64}$' -or
        $uri.Scheme -ne 'https' -or $uri.Host -notin @('github.com', 'www.python.org', 'files.pythonhosted.org')) {
        throw 'Invalid audio runtime download metadata.'
    }
    $file = Join-Path $downloads $asset.file
    if ((Test-Path -LiteralPath $file -PathType Leaf) -and
        (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -eq $asset.sha256) { return $file }

    $temp = "$file.pending"
    $curl = Join-Path $env:SystemRoot 'System32\curl.exe'
    [Console]::Error.WriteLine("Downloading $($asset.file)...")
    try {
        & $curl --fail --location --proto '=https' --proto-redir '=https' --retry 2 --connect-timeout 20 --max-time 1800 --no-progress-meter --output $temp $uri.AbsoluteUri
        if ($LASTEXITCODE -ne 0) { throw "Download failed for $($asset.file)." }
        if ((Get-FileHash -LiteralPath $temp -Algorithm SHA256).Hash -ne $asset.sha256) {
            throw "SHA-256 verification failed for $($asset.file)."
        }
        Move-Item -LiteralPath $temp -Destination $file -Force
    } finally {
        if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force }
    }
    $file
}

function Test-Supertonic($folder) {
    $python = Join-Path $folder 'python.exe'
    if (-not (Test-Path -LiteralPath $python -PathType Leaf)) { return $false }
    $ErrorActionPreference = 'Continue'
    & $python -I -B -c 'import onnxruntime, soundfile, supertonic.cli, uvicorn' *> $null
    $LASTEXITCODE -eq 0
}

if ($runtime.directory -notmatch '^(voicevox-engine|supertonic)-[0-9.]+(-python-[0-9.]+)?$') {
    throw 'Invalid private audio runtime directory.'
}
$target = Join-Path $appData $runtime.directory
$stage = "$target.pending"
$lockFile = Join-Path $appData "setup-$Engine.lock"
$deadline = [DateTime]::UtcNow.AddMinutes(35)
while ($true) {
    try { $lock = [IO.File]::Open($lockFile, 'OpenOrCreate', 'ReadWrite', 'None'); break }
    catch [IO.IOException] {
        if ([DateTime]::UtcNow -ge $deadline -or ($_.Exception.HResult -band 0xffff) -ne 32) { throw }
        Start-Sleep -Milliseconds 500
    }
}

try {
    foreach ($path in @($appData, $target, $stage, $downloads)) {
        $item = Get-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
        if ($item -and ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw "Expected an ordinary audio runtime directory at $path."
        }
    }
    if ($Engine -eq 'voicevox' -and (Test-Path -LiteralPath (Join-Path $target 'run.exe') -PathType Leaf)) { return }
    if ($Engine -eq 'supertonic' -and (Test-Supertonic $target)) { return }
    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
    [void][IO.Directory]::CreateDirectory($stage)
    try {
        if ($Engine -eq 'voicevox') {
            $archive = Get-Artifact $runtime
            $tar = Join-Path $env:SystemRoot 'System32\tar.exe'
            & $tar -xf $archive -C $stage
            if ($LASTEXITCODE -ne 0) { throw 'Could not unpack the verified VOICEVOX Engine.' }
            $entries = @(Get-ChildItem -LiteralPath $stage -Recurse -Filter 'run.exe' -File)
            if ($entries.Count -ne 1) { throw 'The VOICEVOX Engine archive has an unexpected layout.' }
            $unpacked = $entries[0].DirectoryName
        } else {
            Add-Type -AssemblyName System.IO.Compression.FileSystem
            [IO.Compression.ZipFile]::ExtractToDirectory((Get-Artifact $runtime.python), $stage)
            $packages = Join-Path $stage 'site-packages'
            [void][IO.Directory]::CreateDirectory($packages)
            $pip = Get-Artifact $runtime.pip
            Copy-Item -LiteralPath $pip -Destination (Join-Path $stage $runtime.pip.file)
            $pythonPaths = Join-Path $stage 'python313._pth'
            Add-Content -LiteralPath $pythonPaths -Value @('site-packages', $runtime.pip.file) -Encoding ascii
            $python = Join-Path $stage 'python.exe'
            $requirements = Join-Path $PSScriptRoot 'supertonic-windows.txt'
            $pipCache = Join-Path $downloads 'pip-cache'
            & $python -I -B -m pip --isolated --disable-pip-version-check --cache-dir $pipCache install --require-hashes --only-binary=:all: --index-url 'https://pypi.org/simple' --progress-bar off --no-warn-script-location --target $packages -r $requirements
            if ($LASTEXITCODE -ne 0) { throw 'Could not install the verified Supertonic dependencies.' }
            if (-not (Test-Supertonic $stage)) { throw 'The private Python runtime could not load Supertonic.' }
            $unpacked = $stage
        }
        if (Test-Path -LiteralPath $target) { Remove-Item -LiteralPath $target -Recurse -Force }
        [IO.Directory]::Move($unpacked, $target)
    } finally {
        if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
    }
} finally { $lock.Dispose() }
