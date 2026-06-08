# Environment.ps1

$ErrorActionPreference = "Stop"

# Variables globales de déploiement
$Global:AppName = "UserCubeAnA"
$Global:InstallPath = "C:\Applis\UserCubeAnA\Runtime"
$Global:SourcePath = "C:\Applis\ARCHIVES"
$Global:Version = "1.0.0"

# Fonction simple de log
function Write-Log {
    param([string]$Message)

    Write-Output "[ENV] $Message"
}

Write-Log "Environment loaded"
