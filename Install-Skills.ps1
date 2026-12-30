# Install a fixed set of local skills. Existing files must match before any write.
[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidateSet('Antigravity', 'Codex')]
    [string]$Target = 'Antigravity',
    [string]$SkillsDirectory
)
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($SkillsDirectory)) {
    $SkillsDirectory = if ($Target -eq 'Antigravity') {
        Join-Path $HOME '.gemini/config/skills'
    } else {
        Join-Path $HOME '.agents/skills'
    }
}
$root = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($SkillsDirectory)
$names = @(
    'cosplay-portrait-retouch', 'cosplay-frame-edit', 'cosplay-image-composite',
    'cosplay-image-upscale', 'cosplay-basic-edit', 'cosplay-photo-effects'
)
$plan = foreach ($name in $names) {
    $relativePaths = @('SKILL.md', 'references/presets.md', 'agents/openai.yaml')
    if ($name -eq 'cosplay-basic-edit') { $relativePaths += 'assets/mask.html' }
    $folder = Join-Path $root $name
    foreach ($part in $relativePaths) {
        $source = Join-Path (Join-Path $PSScriptRoot $name) $part
        $dest = Join-Path $folder $part
        $hash = (Get-FileHash -Algorithm SHA256 -LiteralPath $source).Hash
        foreach ($p in @($folder, (Split-Path -Parent $dest))) {
            if (Test-Path -LiteralPath $p) {
                $item = Get-Item -LiteralPath $p -Force
                if (-not $item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                    throw "Expected a regular directory at $p"
                }
            }
        }
        $exists = Test-Path -LiteralPath $dest
        if ($exists) {
            $existingHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $dest).Hash
            if ($existingHash -ne $hash) {
                # Git on Windows may change line endings when checking out text files.
                $oldText = [IO.File]::ReadAllText($dest).Replace("`r`n", "`n")
                $sourceText = [IO.File]::ReadAllText($source).Replace("`r`n", "`n")
                if (-not [string]::Equals($oldText, $sourceText, [StringComparison]::Ordinal)) {
                    throw "A different file already exists at $dest. No files copied. Compare versions first."
                }
                $hash = $existingHash
            }
        }
        [pscustomobject]@{Source=$source; Destination=$dest; Hash=$hash; Exists=$exists}
    }
}
$new = @($plan | Where-Object { -not $_.Exists })
if ($new.Count -gt 0) {
    if (-not $PSCmdlet.ShouldProcess($root, "Install $($new.Count) new skill files")) { return }
    foreach ($entry in $new) {
        [IO.Directory]::CreateDirectory((Split-Path -Parent $entry.Destination)) | Out-Null
        [IO.File]::Copy($entry.Source, $entry.Destination, $false)
    }
}
foreach ($entry in $plan) {
    if ((Get-FileHash -Algorithm SHA256 -LiteralPath $entry.Destination).Hash -ne $entry.Hash) {
        throw "Verification failed for $($entry.Destination)"
    }
}
Write-Output "Verified $($names.Count) skills and $($plan.Count) files in $root ($($new.Count) new)."
