global _start

section .data
    ; Declaramos los mensajes para el código
    msg_error_1 db "Error fatal: faltan argumentos", 0A, 0
    msg_error_2 db "Error: No se pudo abrir el archivo", 0

section .text
_start:
    push ebp                ; prólogo
    mov ebp, esp
    sub esp, 6              ; Reservamos 5 bytes: 1 del carácter + 4 del apuntador (archivo)
    mov byte [ebp-6], 0     ; + 1 del carácter nulo

    cmp dword [ebp+4], 2    ; verifica que NO tengamos menos de 2 argumentos
    jl .error_1             ; Si es menor, salta a error 1

    mov eax, 5              ; movemos el descriptor 5 para llamar a sys_open (abrir file)
    mov ebx, [ebp+12]       ; movemos al ebx el espacio de memoria donde está el archivo
    mov ecx, 0
    int 0x80

    mov [ebp-4], eax        ; almacenamos la dirección del archivo
    test eax, eax
    js .error_apertura

ciclo_lectura:
    mov eax, 3              ; llamamos al sys_read
    mov ebx, [ebp-4]        ; le paso la dirección a leer
    mov ecx, 5              ; carácter = [ebp-5]
    mov edx, 1              ; tamaño de lo que va a leer -> carácter = 1 byte
    int 0x80                ; interrupción
    test eax, eax           ; verifico que pudo leerse correctamente
    js .error_lectura       ; salta al error
    jz .fin_ciclo_lectura   ; si llegué al final del archivo, salto
    lea ebx, [ebp-5]
    push ebx
    call print_str          ; llama a la función para imprimir la cadena
    add esp, 4              ; regresa al ebp original
    jmp ciclo_lectura       ; termina el ciclo de lectura

.error_lectura:
    ; imprimir mensaje de error

.fin_ciclo_lectura:
    mov eax, 6
    mov ebx, [ebp-4]
    int 0x80
    jmp .salir

.error_apertura:
    push msg_error_2
    call print_str
    add esp, 4
    push [ebp+12]
    call print_str
    add esp, 4
    jmp .salir

.error_1:
    push msg_error_1
    call print_str
    add esp, 4

.salir:
    add esp, 6
    mov esp, ebp
    pop ebp
    mov eax, 1
    xor ebx, ebx
    int 0x80
