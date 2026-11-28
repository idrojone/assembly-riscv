# ============================================================
#  Nombre:  __NOMBRE__
#  Curso/Asignatura: (ej. Fundamentos de Computadores) - RISC-V
#  Descripcion:
# ============================================================

        .text 0x00400000      # Inicio del segmento de codigo
        .globl main           # Obligatorio: RARS arranca en la etiqueta global main

main:
        # --- instrucciones aqui ---

        # Terminar el programa (syscall 10 = Exit)
        li   a7, 10
        ecall
