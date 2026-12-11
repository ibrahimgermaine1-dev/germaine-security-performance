# Install germaine-security-performance into supported agent skill directories.
param(
    [ValidateSet('all','opencode','claude','agents','cursor','codex')]
    [string]$Agent = 'all',
    [ValidateSet('project','global')]
    [string]$Scope = 'project',
    [string]$Source = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
)

$Name = 'germaine-security-performance'

if (-not (Test-Path (Join-Path $Source 'SKILL.md'))) {
    throw "No SKILL.md found in $Source"
}

$targets = if ($Agent -eq 'all') { @('opencode','claude','agents','cursor','codex') } else { @($Agent) }
$homeDir = $HOME

function Get-Destination([string]$which) {
    $root = if ($Scope -eq 'global') { $homeDir } else { (Get-Location).Path }
    switch ($which) {
        'opencode' { if ($Scope -eq 'global') { Join-Path $root ".config/opencode/skills/$Name" } else { Join-Path $root ".opencode/skills/$Name" } }
        'claude'   { Join-Path $root ".claude/skills/$Name" }
        'agents'   { Join-Path $root ".agents/skills/$Name" }
        'cursor'   { Join-Path $root ".cursor/skills/$Name" }
        'codex'    { Join-Path $root ".codex/skills/$Name" }
    }
}

foreach ($target in $targets) {
    $dest = Get-Destination $target
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    foreach ($item in @('SKILL.md','references','templates','README.md','LICENSE')) {
        Copy-Item -LiteralPath (Join-Path $Source $item) -Destination $dest -Recurse -Force
    }
    Write-Host "Installed $target ($Scope) -> $dest"
}

Write-Host 'Done. Reload skills if your agent requires it, then ask for a Germaine audit.'
