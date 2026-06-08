# Deploy.ps1

$ErrorActionPreference = "Stop"

Write-Output "=== START DEPLOY ==="

# Vérification source
if (!(Test-Path $SourcePath)) {
    throw "Source directory not found: $SourcePath"
}

# Création dossier cible si nécessaire
if (!(Test-Path $InstallPath)) {
    New-Item -Path $InstallPath -ItemType Directory -Force | Out-Null
    Write-Output "Install directory created"
}

# Idempotence simple : fichier version
$versionFile = Join-Path $InstallPath "version.txt"

$currentVersion = ""
if (Test-Path $versionFile) {
    $currentVersion = Get-Content $versionFile -Raw
}

if ($currentVersion -eq $Version) {
    Write-Output "NOCHANGE - Already at version $Version"
    exit 0
}

# Simulation déploiement
Write-Output "Deploying version $Version..."

Copy-Item "$SourcePath\*" $InstallPath -Recurse -Force

# Mise à jour version
Set-Content -Path $versionFile -Value $Version

Write-Output "DEPLOY DONE"

exit 0
