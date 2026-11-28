# ============================================================
#  Ejemplo 4 - Traduccion de un fragmento de C a ensamblador
#
#     int a, b, c, d;
#     a = 20;
#     b = -8;
#     c = (a*15)/(a-b);
#     d = (a*15)%(a-b);
#
#  Registros: a=x8, b=x9, c=x10, d=x11, temporales x12-x15
#  Resultado esperado: c = 10, d = 20
# ============================================================

        .text 0x00400000       # Direccion inicio codigo
        .globl main             # Etiqueta global
main:
        addi x8,  x0, 20        # a = 20
        addi x9,  x0, -8        # b = -8

        addi x12, x0, 15        # temporal: constante 15
        mul  x13, x8, x12       # x13 = a * 15  = 300
        sub  x14, x8, x9        # x14 = a - b   = 28

        div  x10, x13, x14      # c = (a*15)/(a-b) = 300/28 = 10
        rem  x11, x13, x14      # d = (a*15)%(a-b) = 300%28 = 20

        # terminar limpio el programa
        li   a7, 10
        ecall
