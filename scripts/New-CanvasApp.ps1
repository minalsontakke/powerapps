<#
.SYNOPSIS
Creates a new Canvas App for Miles Policy Documentation

.DESCRIPTION
This script creates a new blank Canvas App with the proper structure for the Miles Policy Documentation app.

.EXAMPLE
PS C:\> .\New-CanvasApp.ps1

.NOTES
Requires Power Apps CLI to be installed:
  npm install -g @microsoft/powerapps-cli
#>

param(
    [string]$EnvironmentName = "Default",
    [string]$DisplayName = "Miles Policy Docs",
    [string]$AppFolder = "CanvasApps"
)

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Creating New Canvas App: $DisplayName" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

# Check if PAC CLI is installed
try {
    pac --version | Out-Null
    Write-Host "[OK] Power Apps CLI is installed" -ForegroundColor Green
}
catch {
    Write-Host "[ERROR] Power Apps CLI not found. Install with: npm install -g @microsoft/powerapps-cli" -ForegroundColor Red
    exit 1
}

# Authenticate (if needed)
Write-Host "`nStep 1: Authenticating..." -ForegroundColor Yellow
try {
    pac auth show --environment $EnvironmentName | Out-Null
    Write-Host "[OK] Already authenticated" -ForegroundColor Green
}
catch {
    Write-Host "Please authenticate with: pac auth create --environment $EnvironmentName" -ForegroundColor Yellow
    exit 1
}

# Create the app
Write-Host "`nStep 2: Creating Canvas App..." -ForegroundColor Yellow
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$appName = "MilePolicyDocs_$timestamp"

try {
    pac canvas create `
        --displayName $DisplayName `
        --environment $EnvironmentName `
        --template "BlankApp" `
        --outFolder $AppFolder

    Write-Host "[OK] App created: $DisplayName" -ForegroundColor Green
}
catch {
    Write-Host "[ERROR] Failed to create app: $_" -ForegroundColor Red
    exit 1
}

# Copy the source files
Write-Host "`nStep 3: Setting up app structure..." -ForegroundColor Yellow

$canvasAppPath = "$AppFolder/MilePolicyDocs"
New-Item -ItemType Directory -Force -Path "$canvasAppPath/Screens" | Out-Null
New-Item -ItemType Directory -Force -Path "$canvasAppPath/Components" | Out-Null
New-Item -ItemType Directory -Force -Path "$canvasAppPath/Data" | Out-Null

Write-Host "[OK] Folder structure created" -ForegroundColor Green

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "SUCCESS: Canvas App created successfully!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Open make.powerapps.com" -ForegroundColor White
Write-Host "2. Find the app '$DisplayName'" -ForegroundColor White
Write-Host "3. Click 'Edit' to open Power Apps Studio" -ForegroundColor White
Write-Host "4. Import screens from /docs/building-instructions.md" -ForegroundColor White
Write-Host ""
Write-Host "For detailed instructions, see:" -ForegroundColor Yellow
Write-Host "  - README.md (quick start)" -ForegroundColor White
Write-Host "  - docs/building-instructions.md (detailed guide)" -ForegroundColor White
Write-Host "  - docs/user-guide.md (for end users)" -ForegroundColor White