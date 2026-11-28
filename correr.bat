@echo off
rem Ejecuta un programa en modo consola. Arrastra un .s/.asm sobre este .bat para ejecutarlo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\ejecutar.ps1" %*
