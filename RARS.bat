@echo off
rem Abre el simulador RARS. Arrastra un fichero .s/.asm sobre este .bat para abrirlo cargado.
java -jar "%~dp0herramientas\rars1_6.jar" g %*
