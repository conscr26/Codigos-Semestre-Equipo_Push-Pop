section .data
    msg db "Hola mundo", 10   ; Almacena la cadena de caracteres seguida de un salto de línea
    len equ $ - msg           ; Directiva 'equ' para calcular dinámicamente la longitud de la cadena

section .text
    global _start             ; Indica al enlazador el punto de entrada del programa

_start:                       ; Etiqueta inicial del programa (en minúsculas por convención)
    ; --- Llamada al sistema para imprimir (sys_write) ---
    mov eax, 4                ; Número de syscall para sys_write (equivalente a write)
    mov ebx, 1                ; Descriptor de archivo 1: stdout (salida estándar en pantalla)
    mov ecx, msg              ; Dirección de memoria del mensaje que se quiere imprimir
    mov edx, len              ; Longitud en bytes de lo que se va a escribir
    int 0x80                  ; Interrupción del kernel para ejecutar la llamada al sistema

    ; --- Llamada al sistema para salir (sys_exit) ---
    mov eax, 1                ; Número de syscall para sys_exit (corregido de 0 a 1)
    mov ebx, 0                ; Código de retorno 0 (indica salida exitosa del programa)
    int 0x80                  ; Interrupción del kernel para terminar la ejecución
