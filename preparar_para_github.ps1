$ErrorActionPreference = "Stop"

$source = Split-Path -Parent $MyInvocation.MyCommand.Path
$destination = "F:\lp3\laboratorio3\LP3"

if (-not (Test-Path -LiteralPath $destination)) {
    throw "No existe el destino: $destination"
}

if (-not (Test-Path -LiteralPath (Join-Path $destination ".git"))) {
    throw "El destino no parece ser un repositorio Git: $destination"
}

Write-Host "Copiando el proyecto al repositorio local de GitHub..."

$desktopIni = Join-Path $destination "desktop.ini"
if (Test-Path -LiteralPath $desktopIni) {
    Remove-Item -LiteralPath $desktopIni -Force
}

robocopy $source $destination /E `
    /XD ".git" ".vs" "bin" "obj" "packages" `
    /XF "desktop.ini" "*.user" "*.suo" "*.userosscache" "*.sln.docstates" "*.log" "*.tmp" "*.cache"

$robocopyExitCode = $LASTEXITCODE
if ($robocopyExitCode -gt 7) {
    throw "Robocopy fallo con codigo $robocopyExitCode"
}

Push-Location $destination
try {
    git add -A
    git commit -m "Entrega trabajo practico legal"
    git push origin main
}
finally {
    Pop-Location
}

Write-Host ""
Write-Host "Listo. Revisa GitHub Desktop o entra a https://github.com/mtndeve/LP3"
