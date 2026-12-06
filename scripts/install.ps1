# Amni Ecosystem Plugin Installer & Updater for Windows PowerShell
# Alhaq Studio (alhaq.uk) - Zero-Emoji Compliant

$ErrorActionPreference = "Stop"

$PluginDir = Join-Path $HOME ".agents\plugins\amni-ecosystem"
$RepoUrl = "https://github.com/alhaq-studio/amni-agent-plugin.git"

Write-Host "[INFO] Installing / Updating Amni Ecosystem Plugin for Alhaq Studio..."

if (Test-Path -Path (Join-Path $PluginDir ".git")) {
    Write-Host "[INFO] Existing git repository found at $PluginDir. Pulling latest updates..."
    git -C $PluginDir pull --ff-only
} elseif (Test-Path -Path $PluginDir) {
    Write-Host "[WARNING] Directory $PluginDir exists but is not a git repository."
    Write-Host "[INFO] Backing up and recloning..."
    $BackupDir = "$PluginDir.bak." + (Get-Date -Format "yyyyMMddHHmmss")
    Move-Item -Path $PluginDir -Destination $BackupDir
    git clone $RepoUrl $PluginDir
} else {
    Write-Host "[INFO] Cloning $RepoUrl to $PluginDir..."
    $ParentDir = Split-Path -Parent $PluginDir
    if (-not (Test-Path -Path $ParentDir)) {
        New-Item -ItemType Directory -Path $ParentDir -Force | Out-Null
    }
    git clone $RepoUrl $PluginDir
}

# Link Antigravity's active plugin directory (~/.gemini/config/plugins/amni-ecosystem)
# to the canonical clone (~/.agents/plugins/amni-ecosystem) via an NTFS Junction (no Admin required)
$GeminiRootDir = Join-Path $HOME ".gemini"
$GeminiConfigDir = Join-Path $GeminiRootDir "config"
$GeminiPluginsDir = Join-Path $GeminiConfigDir "plugins"
$GeminiPluginLink = Join-Path $GeminiPluginsDir "amni-ecosystem"

if (-not (Test-Path -Path $GeminiPluginsDir)) {
    New-Item -ItemType Directory -Path $GeminiPluginsDir -Force | Out-Null
}

$NeedsJunction = $true
if (Test-Path -Path $GeminiPluginLink) {
    $Item = Get-Item -Path $GeminiPluginLink -Force
    if ($Item.LinkType -eq "Junction" -or $Item.LinkType -eq "SymbolicLink") {
        $ResolvedTarget = ($Item.Target | Select-Object -First 1)
        if ($ResolvedTarget -and ($ResolvedTarget.TrimEnd('\') -ieq $PluginDir.TrimEnd('\'))) {
            Write-Host "[OK] Antigravity plugin junction already points to $PluginDir"
            $NeedsJunction = $false
        } else {
            Write-Host "[INFO] Updating Antigravity plugin link to $PluginDir..."
            Remove-Item -Path $GeminiPluginLink -Force
        }
    } else {
        # Store backup OUTSIDE ~/.gemini/config/plugins/ so Antigravity does not load it as a duplicate plugin
        $GeminiBackup = Join-Path $GeminiRootDir ("amni-ecosystem.bak." + (Get-Date -Format "yyyyMMddHHmmss"))
        Write-Host "[INFO] Backing up standalone Antigravity plugin copy to $GeminiBackup..."
        try {
            Move-Item -Path $GeminiPluginLink -Destination $GeminiBackup -ErrorAction Stop
        } catch {
            Write-Host "[WARNING] Antigravity currently holds a lock on $GeminiPluginLink (IDE is open)."
            Write-Host "[INFO] Mirroring latest plugin files directly into $GeminiPluginLink..."
            & robocopy $PluginDir $GeminiPluginLink /MIR /XD .git /NFL /NDL /NJH /NJS /NP | Out-Null
            if ($LASTEXITCODE -ge 8) {
                throw "robocopy failed with exit code $LASTEXITCODE"
            }
            $global:LASTEXITCODE = 0
            Write-Host "[OK] Mirrored files into $GeminiPluginLink. Close Antigravity and re-run install.ps1 to convert to an NTFS Junction."
            $NeedsJunction = $false
        }
    }
}

if ($NeedsJunction) {
    New-Item -ItemType Junction -Path $GeminiPluginLink -Target $PluginDir | Out-Null
    Write-Host "[OK] Linked Antigravity plugin directory: $GeminiPluginLink -> $PluginDir"
}

# Ensure amni-ecosystem is enabled in ~/.gemini/config/config.json without disturbing existing settings
$MainConfigPath = Join-Path $GeminiConfigDir "config.json"
if (Test-Path -Path $MainConfigPath) {
    try {
        $MainJson = Get-Content -Path $MainConfigPath -Raw | ConvertFrom-Json
        if (-not $MainJson.PSObject.Properties["plugins"]) {
            $MainJson | Add-Member -MemberType NoteProperty -Name "plugins" -Value ([PSCustomObject]@{})
        }
        if (-not $MainJson.plugins.PSObject.Properties["amni-ecosystem"]) {
            $MainJson.plugins | Add-Member -MemberType NoteProperty -Name "amni-ecosystem" -Value ([PSCustomObject]@{ enabled = $true })
            $MainJson | ConvertTo-Json -Depth 10 | Set-Content -Path $MainConfigPath -Encoding UTF8
            Write-Host "[INFO] Enabled amni-ecosystem in $MainConfigPath"
        } elseif (-not $MainJson.plugins."amni-ecosystem".enabled) {
            $MainJson.plugins."amni-ecosystem".enabled = $true
            $MainJson | ConvertTo-Json -Depth 10 | Set-Content -Path $MainConfigPath -Encoding UTF8
            Write-Host "[INFO] Re-enabled amni-ecosystem in $MainConfigPath"
        }
    } catch {
        Write-Host "[WARNING] Could not parse $MainConfigPath. Please verify amni-ecosystem is enabled manually."
    }
}

# Keep ~/.gemini/config/plugins.json synchronized for legacy / CLI references
$PluginsConfig = Join-Path $GeminiConfigDir "plugins.json"
$NormalizedPluginPath = ($PluginDir -replace "\\", "/")

if (Test-Path -Path $PluginsConfig) {
    try {
        $Json = Get-Content -Path $PluginsConfig -Raw | ConvertFrom-Json
        $Exists = $false
        foreach ($entry in $Json.entries) {
            if ($entry.path -eq $NormalizedPluginPath -or $entry.path -eq $PluginDir) {
                $Exists = $true
                break
            }
        }
        if (-not $Exists) {
            $Json.entries += [PSCustomObject]@{ path = $NormalizedPluginPath }
            $Json | ConvertTo-Json -Depth 4 | Set-Content -Path $PluginsConfig -Encoding UTF8
            Write-Host "[INFO] Registered plugin path in $PluginsConfig"
        }
    } catch {
        Write-Host "[WARNING] Could not parse $PluginsConfig. Please verify manually."
    }
} else {
    $InitialConfig = [PSCustomObject]@{
        entries = @(
            [PSCustomObject]@{ path = $NormalizedPluginPath }
        )
    }
    $InitialConfig | ConvertTo-Json -Depth 4 | Set-Content -Path $PluginsConfig -Encoding UTF8
    Write-Host "[INFO] Created $PluginsConfig with plugin registration"
}

Write-Host "[OK] Amni Ecosystem Plugin successfully installed and synchronized."
Write-Host "[INFO] Canonical Repo: $PluginDir"
Write-Host "[INFO] Antigravity Link: $GeminiPluginLink"
