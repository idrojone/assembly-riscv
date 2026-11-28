# ============================================================
#  Ejemplo 1 - Manipulacion basica de numeros enteros: addi y add
#  Ensenha: sumar/restar con inmediatos y ver el resultado en los registros
# ============================================================

        .text 0x00400000       # Direccion inicio codigo
        .globl main             # Etiqueta global
main:
        addi x8,  x0,  1        # Inicializa x8 con 1
        addi x9,  x0, -2        # Inicializa x9 con -2
        add  x10, x8, x9        # x10 <- x8 + x9

        # terminar limpio el programa
        li   a7, 10
        ecall
