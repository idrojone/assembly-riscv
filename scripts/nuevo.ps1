# Crea un programa nuevo a partir de la plantilla y lo abre en VS Code. Uso:
#   .\scripts\nuevo.ps1 ej5                   -> ejercicios\ej5.s
#   .\scripts\nuevo.ps1 ej5 -Carpeta apuntes  -> apuntes\ej5.s
#   .\scripts\nuevo.ps1 ej5 -SinEditor        -> solo crear el fichero
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Nombre,

    [string]$Carpeta = 'ejercicios',

    [switch]$SinEditor
)

$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$plantilla = Join-Path $raiz 'plantillas\plantilla.s'

if (-not (Test-Path $plantilla)) {
    Write-Error "No se encuentra la plantilla: $plantilla"
    exit 1
}

if ($Nombre -notmatch '\.(s|asm)$') { $Nombre += '.s' }

$destino = Join-Path $raiz $Carpeta
New-Item -ItemType Directory -Force -Path $destino | Out-Null
$ruta = Join-Path $destino $Nombre

if (Test-Path $ruta) {
    Write-Error "El fichero ya existe: $ruta"
    exit 1
}

$nombreBase = [IO.Path]::GetFileNameWithoutExtension($Nombre)
(Get-Content -Path $plantilla -Raw) -replace '__NOMBRE__', $nombreBase |
    Set-Content -Path $ruta -Encoding utf8

Write-Host "Creado: $ruta"

if ((-not $SinEditor) -and (Get-Command code -ErrorAction SilentlyContinue)) {
    code $ruta
}
