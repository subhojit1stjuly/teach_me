#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Inject Teach Me agents into any project

.DESCRIPTION
    This script injects teach_me learning agents into a project's .github/agents/ directory.
    Can be used with Git submodules or standalone installs.

.PARAMETER TargetProject
    Path to the target project where agents should be injected.
    If not specified, uses current directory.

.PARAMETER Method
    How to inject agents:
    - "symlink" (default): Create symbolic links (requires admin on Windows)
    - "copy": Copy agent files
    - "hardlink": Create hard links

.PARAMETER IncludeSkills
    If specified, also copies the skills/ directory to target project

.EXAMPLE
    .\inject-agents.ps1
    Inject agents into current directory using symlinks

.EXAMPLE
    .\inject-agents.ps1 -TargetProject "D:\MyProject" -Method copy
    Copy agents to D:\MyProject

.EXAMPLE
    .\inject-agents.ps1 -TargetProject "D:\MyProject" -IncludeSkills
    Inject agents and copy skills to D:\MyProject
#>

param(
    [Parameter(Position = 0)]
    [string]$TargetProject = ".",
    
    [Parameter()]
    [ValidateSet("symlink", "copy", "hardlink")]
    [string]$Method = "symlink",
    
    [Parameter()]
    [switch]$IncludeSkills
)

# Colors
$ColorSuccess = "Green"
$ColorError = "Red"
$ColorWarning = "Yellow"
$ColorInfo = "Cyan"
$ColorGray = "Gray"

Write-Host "`n🎓 Teach Me Agent Injection Tool" -ForegroundColor $ColorInfo
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor $ColorGray

# Resolve paths
$teachMeRoot = Split-Path -Parent $PSScriptRoot | Split-Path -Parent | Split-Path -Parent
$targetPath = Resolve-Path $TargetProject -ErrorAction SilentlyContinue

if (-not $targetPath) {
    $targetPath = $TargetProject
    if (-not (Test-Path $targetPath)) {
        Write-Host "`n❌ Target project not found: $targetPath" -ForegroundColor $ColorError
        exit 1
    }
}

$sourceAgentsDir = Join-Path $teachMeRoot ".teach\agents"
$targetAgentsDir = Join-Path $targetPath ".github\agents"
$sourceSkillsDir = Join-Path $teachMeRoot "skills"
$targetSkillsDir = Join-Path $targetPath "skills"

Write-Host "`n📂 Configuration:" -ForegroundColor $ColorInfo
Write-Host "   Source: $teachMeRoot" -ForegroundColor $ColorGray
Write-Host "   Target: $targetPath" -ForegroundColor $ColorGray
Write-Host "   Method: $Method" -ForegroundColor $ColorGray
Write-Host ""

# Verify source
if (-not (Test-Path $sourceAgentsDir)) {
    Write-Host "❌ Source agents directory not found: $sourceAgentsDir" -ForegroundColor $ColorError
    exit 1
}

# Create target .github/agents if needed
if (-not (Test-Path $targetAgentsDir)) {
    New-Item -ItemType Directory -Path $targetAgentsDir -Force | Out-Null
    Write-Host "✅ Created .github\agents directory" -ForegroundColor $ColorSuccess
}

# Get agent files
$agentFiles = Get-ChildItem -Path $sourceAgentsDir -Filter "teachme.*.agent.md"

if ($agentFiles.Count -eq 0) {
    Write-Host "❌ No teachme agent files found in $sourceAgentsDir" -ForegroundColor $ColorError
    exit 1
}

Write-Host "📝 Found $($agentFiles.Count) teachme agents to inject`n" -ForegroundColor $ColorInfo

# Inject agents
$successCount = 0
$failCount = 0
$skipCount = 0

foreach ($file in $agentFiles) {
    $targetFile = Join-Path $targetAgentsDir $file.Name
    $relativeSource = $file.FullName
    
    try {
        # Check if target already exists
        if (Test-Path $targetFile) {
            # Check if it's already a symlink/hardlink pointing to our source
            $existingTarget = $null
            if ((Get-Item $targetFile).Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
                # It's a symlink
                $existingTarget = (Get-Item $targetFile).Target
            }
            
            if ($existingTarget -and $existingTarget -eq $relativeSource) {
                Write-Host "  ⏭️  $($file.Name) (already linked)" -ForegroundColor $ColorGray
                $skipCount++
                continue
            }
            
            # Remove existing file
            Remove-Item $targetFile -Force
        }
        
        # Inject based on method
        switch ($Method) {
            "symlink" {
                # Try to create symbolic link
                try {
                    New-Item -ItemType SymbolicLink -Path $targetFile -Target $relativeSource -Force | Out-Null
                    Write-Host "  🔗 $($file.Name) (symlinked)" -ForegroundColor $ColorSuccess
                    $successCount++
                } catch {
                    Write-Host "  ⚠️  $($file.Name) (symlink failed, falling back to copy)" -ForegroundColor $ColorWarning
                    Copy-Item -Path $relativeSource -Destination $targetFile -Force
                    Write-Host "     ✅ Copied instead" -ForegroundColor $ColorSuccess
                    $successCount++
                }
            }
            
            "hardlink" {
                New-Item -ItemType HardLink -Path $targetFile -Target $relativeSource -Force | Out-Null
                Write-Host "  🔗 $($file.Name) (hardlinked)" -ForegroundColor $ColorSuccess
                $successCount++
            }
            
            "copy" {
                Copy-Item -Path $relativeSource -Destination $targetFile -Force
                Write-Host "  ✅ $($file.Name) (copied)" -ForegroundColor $ColorSuccess
                $successCount++
            }
        }
    } catch {
        Write-Host "  ❌ $($file.Name) (failed: $($_.Exception.Message))" -ForegroundColor $ColorError
        $failCount++
    }
}

# Handle skills if requested
if ($IncludeSkills) {
    Write-Host "`n📚 Copying skills directory..." -ForegroundColor $ColorInfo
    
    if (-not (Test-Path $sourceSkillsDir)) {
        Write-Host "  ⚠️  Skills directory not found in source" -ForegroundColor $ColorWarning
    } elseif (Test-Path $targetSkillsDir) {
        Write-Host "  ⏭️  Skills directory already exists in target, skipping" -ForegroundColor $ColorGray
    } else {
        Copy-Item -Path $sourceSkillsDir -Destination $targetPath -Recurse -Force
        $skillCount = (Get-ChildItem $targetSkillsDir -Directory).Count
        Write-Host "  ✅ Copied skills/ directory ($skillCount skills)" -ForegroundColor $ColorSuccess
    }
}

# Summary
Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor $ColorGray
Write-Host "📊 Injection Summary:" -ForegroundColor $ColorInfo
Write-Host "   ✅ Successful: $successCount" -ForegroundColor $ColorSuccess
Write-Host "   ⏭️  Skipped: $skipCount" -ForegroundColor $ColorGray
Write-Host "   ❌ Failed: $failCount" -ForegroundColor $(if ($failCount -gt 0) { $ColorError } else { $ColorGray })
Write-Host ""

# Show available commands
Write-Host "🎯 Available commands in target project:" -ForegroundColor $ColorInfo
Write-Host ""

$injectedAgents = Get-ChildItem -Path $targetAgentsDir -Filter "teachme.*.agent.md" | Sort-Object Name
foreach ($agent in $injectedAgents) {
    $cmdName = "/" + ($agent.BaseName -replace '\.agent$', '')
    Write-Host "  $cmdName" -ForegroundColor $ColorWarning
}

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor $ColorGray

# Instructions
Write-Host "`n🚀 Next Steps:" -ForegroundColor $ColorInfo
Write-Host "  1. Open VS Code in target project:" -ForegroundColor "White"
Write-Host "     code `"$targetPath`"" -ForegroundColor $ColorGray
Write-Host ""
Write-Host "  2. Open GitHub Copilot Chat (Ctrl+Alt+I)" -ForegroundColor "White"
Write-Host ""
Write-Host "  3. Type: /teachme.philosophy" -ForegroundColor $ColorWarning
Write-Host ""
Write-Host "  4. Start learning! 🎓" -ForegroundColor "White"
Write-Host ""

if ($Method -eq "symlink") {
    Write-Host "💡 Note: Symlinks allow automatic updates when teach_me changes!" -ForegroundColor $ColorInfo
    Write-Host "   Any updates to teach_me will reflect immediately in this project." -ForegroundColor $ColorGray
    Write-Host ""
}

# Exit with appropriate code
if ($failCount -gt 0) {
    exit 1
} else {
    exit 0
}
