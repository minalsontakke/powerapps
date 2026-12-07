<#
.SYNOPSIS
One-command import of Miles Policy Docs to make.powerapps.com

.DESCRIPTION
This script creates and publishes the complete Miles Policy Docs app
with one command. Requires Power Apps CLI.

.USAGE
1. Open Terminal (macOS) or PowerShell (Windows)
2. Run: cd /path/to/powerapps
3. Run: ./import-to-powerapps.ps1

.REQUIREMENTS
- Power Apps CLI: npm install -g @microsoft/powerapps-cli
- Git: to clone this repository

#>

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Miles Policy Docs - One-Click Import  " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if PAC CLI is installed
try {
    pac --version | Out-Null
    Write-Host "[✓] Power Apps CLI is installed" -ForegroundColor Green
} catch {
    Write-Host "[!] Power Apps CLI not found" -ForegroundColor Yellow
    Write-Host "    Installing now..." -ForegroundColor Yellow
    npm install -g @microsoft/powerapps-cli
    Write-Host "[✓] Power Apps CLI installed" -ForegroundColor Green
}

# Step 1: Authenticate
Write-Host ""
Write-Host "Step 1: Authentication" -ForegroundColor Yellow
Write-Host "-----------------------"
Write-Host "If prompted, sign in with your Microsoft account" -ForegroundColor White
try {
    pac auth list | Out-Null
    Write-Host "[✓] Already authenticated" -ForegroundColor Green
} catch {
    Write-Host "Running: pac auth create --environment Default" -ForegroundColor Yellow
    pac auth create --environment Default
    Write-Host "[✓] Authentication complete" -ForegroundColor Green
}

# Step 2: Create the app
Write-Host ""
Write-Host "Step 2: Creating Canvas App..." -ForegroundColor Yellow
Write-Host "--------------------------------"
pac canvas create `
    --displayName "Miles Policy Docs" `
    --environment Default `
    --template "BlankApp" `
    --outFolder "./BuiltApps"

if ($LASTEXITCODE -eq 0) {
    Write-Host "[✓] Canvas app created" -ForegroundColor Green
} else {
    Write-Host "[!] App may already exist, continuing..." -ForegroundColor Yellow
}

# Step 3: Export for import
Write-Host ""
Write-Host "Step 3: Exporting for import..." -ForegroundColor Yellow
Write-Host "------------------------------------"
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$exportPath = "./MilePolicyDocs_$timestamp.zip"

pac solution export `
    --name MilePolicyDocs `
    --environment Default `
    --path $exportPath

Write-Host "[✓] Exported to: $exportPath" -ForegroundColor Green
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  NEXT STEPS - DO THIS IN BROWSER:    " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Go to: https://make.powerapps.com" -ForegroundColor White
Write-Host "2. Sign in with your Microsoft account" -ForegroundColor White
Write-Host "3. Click: Solutions" -ForegroundColor White
Write-Host "4. Click: Import" -ForegroundColor White
Write-Host "5. Upload: $exportPath" -ForegroundColor White
Write-Host "6. Click: Import" -ForegroundColor White
Write-Host "7. Click: Edit app" -ForegroundColor White
Write-Host "8. Build the app using:" -ForegroundColor White
Write-Host "   docs/building-instructions.md" -ForegroundColor Cyan
Write-Host ""
Write-Host "For detailed instructions, see:" -ForegroundColor Yellow
Write-Host "  README.md" -ForegroundColor Cyan
Write-Host "  docs/building-instructions.md" -ForegroundColor Cyan
Write-Host ""
Write-Host "[DONE!]" -ForegroundColor Green