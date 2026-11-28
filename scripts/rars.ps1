# Abre el simulador RARS (GUI). Uso:
#   .\scripts\rars.ps1                        -> RARS sin fichero cargado
#   .\scripts\rars.ps1 ruta\al\programa.s     -> RARS con el programa abierto
param(
    [Parameter(Position = 0)]
    [string]$Fichero
)

$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$jar = Join-Path $raiz 'herramientas\rars1_6.jar'

if (-not (Test-Path $jar)) {
    Write-Error "No se encuentra el simulador: $jar"
    exit 1
}

$argumentList = @('-jar', $jar, 'g')   # 'g' = forzar modo grafico

if ($Fichero) {
    $ruta = (Resolve-Path -Path $Fichero).Path
    $argumentList += $ruta
}

Start-Process -FilePath 'java' -ArgumentList $argumentList -WorkingDirectory $raiz
