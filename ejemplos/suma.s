# ============================================================
#  Suma de dos enteros leidos por teclado
#  Ensenya: syscalls de E/S de RARS
#     a7=5 ReadInt (entro -> a0)   a7=1 PrintInt (a0 -> salida)
#     a7=4 PrintString             a7=10 Exit
#  Pruueba: ejecutar en consola ->  .\scripts\ejecutar.ps1 ejemplos\suma.s
# ============================================================

        .data
cab:    .asciz "Introduce dos enteros: "
res:    .asciz "La suma es: "
nl:     .asciz "\n"

        .text 0x00400000
        .globl main

main:
        la   a0, cab                  # imprimir aviso
        li   a7, 4
        ecall

        li   a7, 5                    # leer primer entero -> a0
        ecall
        mv   t0, a0                   # t0 = primer operando

        li   a7, 5                    # leer segundo entero -> a0
        ecall
        mv   t1, a0                   # t1 = segundo operando

        add  t2, t0, t1               # t2 = t0 + t1

        la   a0, res                  # imprimir "La suma es: "
        li   a7, 4
        ecall

        mv   a0, t2                   # valor a imprimir
        li   a7, 1                    # PrintInt
        ecall

        la   a0, nl                    # salto de linea final
        li   a7, 4
        ecall

        li   a7, 10                   # Exit
        ecall
