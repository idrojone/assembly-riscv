# ============================================================
#  Hola mundo en RISC-V (RARS)
#  Ensenya: segmento .data, etiquetas, pseudoinstruccion la
#           y syscall 4 (imprimir cadena por consola)
# ============================================================

        .data
msg:    .asciz "Hola, mundo!\n"     # cadena terminada en '\0'; \n = salto de linea

        .text 0x00400000             # Inicio del segmento de codigo
        .globl main                  # RARS arranca en la etiqueta global main

main:
        la   a0, msg                 # a0 <- direccion de memoria de la cadena
        li   a7, 4                   # a7 = 4 -> syscall PrintString
        ecall                        # ejecuta la syscall

        li   a7, 10                  # a7 = 10 -> syscall Exit
        ecall
