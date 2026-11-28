# Ejecuta un programa de RISC-V en modo consola con RARS. Uso:
#   .\scripts\ejecutar.ps1 ejemplo.s
#   .\scripts\ejecutar.ps1 ejemplo.s -Registros x8,x9,x10
#   .\scripts\ejecutar.ps1 ejemplo.s -Registros a0,a1 -Dec
#   .\scripts\ejecutar.ps1 ejemplo.s -SoloEnsamblar
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Fichero,

    # Registros a mostrar al terminar, separados por comas (ej: x10,x11 o a0,t0)
    [string[]]$Registros,

    # Mostrar registros/memoria en decimal en vez de hexadecimal
    [switch]$Dec,

    # Maximo de instrucciones a ejecutar (proteccion contra bucles infinitos)
    [int]$Pasos = 0,

    # Solo ensamblar (comprobar errores de sintaxis) sin ejecutar
    [switch]$SoloEnsamblar
)

$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$jar = Join-Path $raiz 'herramientas\rars1_6.jar'

if (-not (Test-Path $jar)) {
    Write-Error "No se encuentra el simulador: $jar"
    exit 1
}

$ruta = (Resolve-Path -Path $Fichero).Path

$argumentList = @('-jar', $jar, 'nc')      # nc: sin banner de copyright
$argumentList += 'sm'                      # sm: empezar en la etiqueta global main
$argumentList += 'ae1'                     # ae1: codigo de salida 1 si falla el ensamblado
$argumentList += 'se1'                     # se1: codigo de salida 1 si falla la ejecucion

if ($SoloEnsamblar) { $argumentList += 'a' }   # a: solo ensamblar
if ($Dec)           { $argumentList += 'dec' }
if ($Pasos -gt 0)   { $argumentList += "$Pasos" }

if ($Registros) {
    foreach ($item in $Registros) {
        foreach ($r in ($item -split ',')) {
            $r = $r.Trim()
            if ($r) { $argumentList += $r }
        }
    }
}

$argumentList += $ruta

& java @argumentList
exit $LASTEXITCODE
