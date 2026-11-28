# ============================================================
#  Ejemplo 2 - Multiplicacion de enteros: mul / mulh y deteccion de desbordamiento
#
#  mul  guarda los 32 bits de MENOR peso del producto.
#  mulh guarda los 32 bits de MAYOR peso: si no es 0, el resultado NO cabe en 32 bits.
#  Ejecutalo paso a paso (F7) y observa x9, x10, x20 y x21.
# ============================================================

        .text 0x00400000       # Direccion inicio codigo
        .globl main             # Etiqueta global
main:
        addi x8, x0, 2000       # Inicializa registro x8 con 2000
        mul  x9, x8, x8         # x9  <- x8 * x8. 32 bits de menor peso de A (4.000.000)
        mulh x20, x8, x8        # x20 <- x8 * x8. 32 bits de mayor peso de A (0 -> no hay desbordamiento)
        mul  x10, x8, x9        # x10 <- x8 * x9. 32 bits de menor peso de B
        mulh x21, x8, x9        # x21 <- x8 * x9. 32 bits de mayor peso de B (distinto de 0 -> SI desborda)

        # terminar limpio el programa
        li   a7, 10
        ecall
