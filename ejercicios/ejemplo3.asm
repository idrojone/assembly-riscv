# ============================================================
#  Ejemplo 3 - Division de enteros: cociente (div) y resto (rem)
#  Division de enteros: cociente (div) y resto (rem)
# ============================================================

        .text 0x00400000       # Direccion inicio codigo
        .globl main             # Etiqueta global
main:
        addi x8, x0, 43         # Inicializa x8 con 43
        addi x9, x0, 12         # Inicializa x9 con 12
        div  x10, x8, x9        # Cociente de x8 / x9  -> x10 = 3
        rem  x11, x8, x9        # Resto de x8 / x9     -> x11 = 7

        # terminar limpio el programa
        li   a7, 10
        ecall
