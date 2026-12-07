<#
.SYNOPSIS
Exports the Canvas App as a .msapp file for distribution

.DESCRIPTION
This script exports the Canvas App as a .msapp file that can be imported into other environments.

.EXAMPLE
PS C:\> .\Export-App.ps1 -Environment "Production"

.NOTES
Requires Power Apps CLI to be installed.
#>

param(
    [string]$EnvironmentName = "Default",
    [string]$AppName = "MilePolicyDocs",
    [string]$OutputPath = "./exports"
)

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Exporting Canvas App: $AppName" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

# Create output directory if it doesn't exist
New-Item -ItemType Directory -Force -Path $OutputPath | Out-Null

# Export the app
Write-Host "`nExporting app..." -ForegroundColor Yellow

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$outputFile = "$OutputPath/$AppName_$timestamp.msapp"

try {
    pac canvas export `
        --environment $EnvironmentName `
        --name $AppName `
        --fileName $outputFile

    Write-Host "[OK] App exported to: $outputFile" -ForegroundColor Green
    Write-Host "`nYou can now import this file in make.powerapps.com" -ForegroundColor White
}
catch {
    Write-Host "[ERROR] Failed to export app: $_" -ForegroundColor Red
    exit 1
}

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "Export Complete!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan