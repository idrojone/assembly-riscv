# 🛠️ Playground de Assembly — RISC-V con RARS

Repositorio listo para **practicar programación en ensamblador RISC-V** desde cero con
el simulador [**RARS**](https://github.com/TheThirdOne/rars) (*RISC-V Assembler, Simulator
and Runtime*): un editor, un programa ensamblador y un simulador con ventana de registros
y memoria, todo en una sola aplicación.

Solo necesitas **Java**. El resto (editor, scripts, ejemplos) ya está aquí.

---

## 1. Requisitos

| Componente | Necesario para... | Dónde conseguirlo |
|---|---|---|
| **Java 8 o superior** | Ejecutar RARS (obligatorio) | <https://adoptium.net> o `winget install EclipseAdoptium.Temurin.21.JRE` |
| **VS Code** *(opcional)* | Escribir el código con resaltado de sintaxis | <https://code.visualstudio.com> |
| **Git** *(opcional)* | Guardar la evolución de tus prácticas | <https://git-scm.com> |

Comprueba que Java está instalado abriendo una terminal:

```bash
java -version
```

**Windows:** el simulador se lanza con doble clic en `RARS.bat`.
**Linux / macOS:** `java -jar herramientas/rars1_6.jar`

---

## 2. Estructura del repositorio

```
.
├── README.md                  ← esta guía
├── RARS.bat                   ← (Windows) doble clic = abrir el simulador
│                                  arrastra un .s/.asm encima = abrirlo ya cargado
├── correr.bat                 ← (Windows) arrastra un .s encima = ejecutarlo en consola
├── plantillas\
│   └── plantilla.s            ← plantilla base de todo programa nuevo
├── ejemplos\
│   ├── hola-mundo.s           ← segmento .data, la, syscall 4 (imprimir texto)
│   └── suma.s                 ← leer enteros y escribir por consola (syscalls 5/1/11/10)
├── ejercicios\                ← ejemplos resueltos de enteros:
│   ├── ejemplo1.s             ←   addi / add, direcciones y códigos máquina
│   ├── ejemplo2.asm           ←   mul / mulh y desbordamiento
│   ├── ejemplo3.asm           ←   div / rem (cociente y resto)
│   └── ejemplo4.asm           ←   traducción de un fragmento de C a ensamblador
├── scripts\                   ← atajos de terminal (PowerShell)
│   ├── rars.ps1               ←   abrir RARS con un fichero
│   ├── ejecutar.ps1           ←   ejecutar sin interfaz y ver registros al final
│   └── nuevo.ps1              ←   crear un programa nuevo desde la plantilla
├── herramientas\
│   └── rars1_6.jar            ← el simulador RARS 1.6
└── .vscode\                   ← configuración de VS Code para .s / .asm
```

> **Nota sobre `ejercicios\`:** los cuatro `ejemplo*` son los programas clásicos de
> iniciación (suma, multiplicación con desbordamiento, división y un programa completo
> en C traducido a ensamblador). Úsalos como referencia y mete ahí tus propios ejercicios.

---

## 3. Cómo empezar en 60 segundos

### Opción A — Interfaz gráfica de RARS (la recomendada para aprender)

1. Doble clic en **`RARS.bat`** (Windows) o ejecuta `java -jar herramientas/rars1_6.jar`.
2. `File ▸ Open...` → abre `ejemplos\hola-mundo.s`.
3. **F3** (`Run ▸ Assemble`) → **F7** (`Run ▸ Step`, paso a paso) → mira cómo cambian los
   registros de la ventana izquierda.

Arrastra cualquier fichero `.s`/`.asm` **encima de `RARS.bat`** y se abre ya cargado.

### Opción B — VS Code + RARS

1. Abre esta carpeta en VS Code (`code .` o `File ▸ Open Folder`).
2. Escribe tu código en un fichero `.s` y guárdalo (Ctrl+S).
3. Vuelve a RARS y pulsa **F3** para ensamblar (o ábrelo desde RARS: se ensambla solo).

La extensión *RISC-V Support* (VS Code la sugiere al abrir el repo) da resaltado de
sintaxis y snippets de instrucciones.

### Opción C — Todo desde la terminal (sin ratón)

```powershell
# Crear un programa nuevo desde la plantilla (y abrirlo en VS Code)
.\scripts\nuevo.ps1 mi_primer_programa

# Ejecutarlo y ver los valores de unos registros al terminar
.\scripts\ejecutar.ps1 ejemplos\hola-mundo.s
.\scripts\ejecutar.ps1 ejercicios\ejemplo1.s -Registros x8,x9,x10
.\scripts\ejecutar.ps1 ejercicios\ejemplo4.asm -Registros x10,x11 -Dec   # en decimal

# Solo comprobar que ensambla (errores de sintaxis), sin ejecutar
.\scripts\ejecutar.ps1 mi_programa.s -SoloEnsamblar

# Protección contra bucles infinitos: máximo 1000 instrucciones
.\scripts\ejecutar.ps1 mi_programa.s -Pasos 1000
```

En **Linux/macOS** el equivalente directo es siempre el mismo:

```bash
java -jar herramientas/rars1_6.jar nc sm ae1 se1 mi_programa.s x10 x11
```

---

## 4. Flujo de trabajo habitual

```
editar (VS Code o el editor de RARS)
        │  Ctrl+S
        ▼
F3  Run ▸ Assemble      ← traduce a código máquina; MIRA LA PESTAÑA "Messages"
        │                   (ahí salen los errores de ensamblado)
        ▼
F7  Run ▸ Step          ← una instrucción; observa los registros x0…x31
F5  Run ▸ Go            ← ejecución completa
        ▼
comprueba los valores en la ventana de registros y de memoria
```

Trucos:

- Los colores de los registros al ejecutar indican **qué registros cambiaron**.
- La línea **amarilla** es la siguiente instrucción a ejecutar.
- En la ventana de segmento de código verás, por instrucción: dirección (`Address`),
  código máquina en hexadecimal (`Code`), nemónico (`Basic`) y tu código fuente (`Source`).
  Ahí respondes directamente preguntas como *“¿en qué dirección está? ¿cómo se codifica?”*.

---

## 5. Configuración recomendada de RARS (menú Settings)

- **Hexadecimal** por defecto para registros y memoria (cambia a decimal cuando convenga).
- **Assemble on program open** activado → ensambla al cargar el fichero.
- **Pseudo-instructions** permitidas (viene activado por defecto).
- **Start at `main`** activado → por eso todo programa lleva:
  ```asm
  .globl main
  main:
  ```
  Sin esa etiqueta, RARS empezaría por la primera instrucción del fichero y los
  resultados no serían los esperados.

---

## 6. Teclas rápidas de RARS

| Tecla | Acción |
|---|---|
| **F3** | `Run ▸ Assemble` — ensamblar y cargar en memoria |
| **F5** | `Run ▸ Go` — ejecutar todo |
| **F7** | `Run ▸ Step` — ejecutar una instrucción (paso a paso) |
| Ctrl+E | Volver al editor (`Edit` tab) |
| Ctrl+R | Volver a las ventanas de registros/memoria (`Run` tab) |

---

## 7. Plantilla de todo programa nuevo

```asm
# Nombre: mi_programa
        .text 0x00400000      # Inicio del segmento de código
        .globl main            # Obligatorio: RARS arranca en "main"

main:
        # --- tu código aquí ---

        li   a7, 10           # syscall 10 = terminar el programa
        ecall
```

O bien genera una copia con `.\scripts\nuevo.ps1 nombre`.

**Anatomía de un programa:**

| Elemento | Ejemplo | Significado |
|---|---|---|
| Directiva de sección | `.text 0x00400000` | “a partir de aquí, instrucciones” |
| Directiva de datos | `.data` / `.asciz "hola"` / `.word 5` | variables y cadenas |
| Directiva de ensamblador | `.globl main` | exporta la etiqueta `main` |
| Etiqueta | `main:` / `bucle:` | nombre de una dirección de memoria |
| Pseudoinstrucción | `li x8, 100`, `mv t0, a0` | se traduce en 1+ instrucciones reales |
| Instrucción real | `add x10, x8, x9` | 1 instrucción máquina (4 bytes) |
| Comentario | `# hasta fin de línea` | lo ignora el ensamblador |

**Registros más usados (convención RISC-V):**

| Nombre | Uso |
|---|---|
| `x0` (`zero`) | siempre vale 0 |
| `x1` (`ra`) | dirección de retorno |
| `x2` (`sp`) | puntero de pila |
| `x8`–`x9` (`s0`,`s1`) | variables guardadas (callee-saved) |
| `x10`–`x17` (`a0`–`a7`) | argumentos de funciones/syscalls y retorno |
| `x5`–`x7`, `x28`–`x31` (`t0`–`t6`) | temporales, se pierden al llamar a otra función |

---

## 8. Ejemplos incluidos

| Fichero | Qué enseña |
|---|---|
| `ejemplos\hola-mundo.s` | segmento `.data`, etiquetas, `la` y syscall 4 (imprimir cadena) |
| `ejemplos\suma.s` | syscalls de E/S: 5 (leer entero), 1 (imprimir entero), 11 (char), 10 (salir) |
| `ejercicios\ejemplo1.s` | `addi`, `add`, códigos máquina y direcciones |
| `ejercicios\ejemplo2.asm` | `mul`, `mulh` y **desbordamiento** de 32 bits |
| `ejercicios\ejemplo3.asm` | `div`, `rem` (cociente y resto) |
| `ejercicios\ejemplo4.asm` | traducción de C a ensamblador: `c = (a*15)/(a-b)`, `d = (a*15)%(a-b)` |

Los ejemplos 2-4 **no imprimen nada**: sus resultados se leen directamente en la ventana
de **registros** de RARS (ese es justamente el ejercicio). En modo consola, añadeles
`li a7, 1 / ecall` para imprimir o usa `-Registros` del script `ejecutar.ps1`.

---

## 9. Syscalls útiles (RARS)

Se pone el número en `a7` y se ejecuta `ecall`:

| a7 | Syscall | Entrada | Salida |
|---|---|---|---|
| 1 | PrintInt | `a0` = entero | imprime entero |
| 4 | PrintString | `a0` = dirección de la cadena | imprime texto |
| 5 | ReadInt | — | `a0` = entero leído |
| 10 | Exit | — | termina el programa |
| 11 | PrintChar | `a0` = código ASCII | imprime 1 carácter |
| 34 | PrintHexInt | `a0` = entero | imprime en hexadecimal |
| 35 | PrintBinary | `a0` = entero | imprime en binario |
| 93 | Exit2 | `a0` = código | termina con código de salida |

Documentación completa: en RARS, `Help ▸ RARS Syscalls`.

> ⚠️ **Modo consola:** `ReadInt` (a7=5) consume **una línea entera por llamada**.
> Si ejecutas sin interfaz, pon un número por línea en el fichero de entrada:
> `java -jar herramientas/rars1_6.jar nc sm ejemplos\suma.s < entrada.txt`

---

## 10. Errores frecuentes

| Síntoma | Causa probable |
|---|---|
| *“Label main must be defined…”* | Falta `.globl main` y/o la etiqueta `main:` |
| *“Syntax error”* en la pestaña Messages | Falta un operando, coma mal puesta o directiva mal escrita |
| El programa “no hace nada” en F5 | No has pulsado F3 antes, o no hay `ecall` de salida |
| Valor de registro que “no cuadra” | Estás mirando hexadecimal y esperabas decimal (Settings), o hay **desbordamiento** (usa `mulh` para detectarlo) |
| *“Attempt to execute non-instruction”* | Se acabó el programa: añade `li a7, 10 / ecall` al final |
| `java` no reconocido en terminal | Reinstala Java marcando “Add to PATH” o reinicia la terminal |

---

## 11. (Opcional) Toolchain real de RISC-V en Linux/WSL

RARS **simula** RISC-V: perfecto para aprender y para las prácticas. Si más adelante
quieres ensamblar, enlazar y ejecutar código RISC-V de verdad (o compilar C a
ensamblador con `gcc -S`), en Ubuntu/WSL:

```bash
sudo apt update
sudo apt install -y gcc-riscv64-linux-gnu binutils-riscv64-linux-gnu qemu-user
```

```c
// ejemplo.c
int suma(int a, int b) { return a + b; }
```

```bash
riscv64-linux-gnu-gcc -S -O2 -o ejemplo.s ejemplo.c   # ver el ensamblador que genera C
riscv64-linux-gnu-gcc -c ejemplo.o ejemplo.c
qemu-riscv64 ./a.out                                   # ejecutar binario RISC-V emulado
```

Alternativas interesantes: [Venus](https://github.com/venusjs/venus) (simulador web,
ideal para compartir ejercicios en un enlace) y [Compiler Explorer](https://godbolt.org)
(ves el ensamblador que produce C/C++ en tiempo real).

---

## 12. (Opcional) Versionar tu progreso con git

```bash
git init
git add .
git commit -m "Playground de ensamblador RISC-V"
```

Así podrás ver qué cambiaste en cada ejercicio y volver atrás si rompes algo.

---

## Referencias

- RARS (código, issues, más info): <https://github.com/TheThirdOne/rars>
- Especificación RISC-V (capítulos de base y extensiones): <https://riscv.org/technical/specifications/>
- Guía de referencia rápida de instrucciones: <https://riscv-programming.org/cheatsheet>
- El manual de usuario de RARS también está dentro del propio programa: `Help`

Hecho para practicar: `add`, `sub`, `and`, `or`, `xor`, `sll`, `lw`/`sw`, `beq`/`bne`,
`jal`/`jr`, bucles, subrutinas, pila y llamadas a funciones. ¡A ensamblar! 🚀
