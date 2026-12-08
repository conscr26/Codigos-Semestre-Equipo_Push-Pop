section .data
    str db "-123", 0xA       ; Cadena de texto de ejemplo a convertir (con salto de línea al final)
    len equ $ - str          ; Longitud de la cadena

section .bss
    resultado resd 1         ; Variable en memoria para almacenar el número entero final

section .text
    global _start

_start:
    mov ecx, str             ; ECX apunta al inicio de nuestra cadena
    mov al, [ecx]            ; Cargamos el primer carácter en el registro AL
    mov bl, 1                ; BL funcionará como indicador de signo (1 = positivo por defecto)
    
    cmp al, '-'              ; ¿El primer carácter es un signo menos?
    jne convertir            ; Si no es '-', saltamos directo a la conversión
    
    mov bl, -1               ; Si sí es '-', guardamos -1 en BL
    inc ecx                  ; Avanzamos el puntero para saltar el carácter '-'

convertir:
    xor eax, eax             ; EAX acumulará el número entero (lo inicializamos en 0)
    xor edx, edx             ; Limpiamos EDX para usarlo de apoyo

bucle:
    mov dl, [ecx]            ; Leemos el carácter actual de la cadena
    cmp dl, 0xA              ; ¿Es un salto de línea (Enter)? Si es así, terminamos
    je fin
    cmp dl, 0                ; ¿Es el fin de la cadena (null)? Si es así, terminamos
    je fin
    
    sub dl, '0'              ; Convertimos de código ASCII a valor numérico ('0' es 48)
    imul eax, eax, 10        ; Multiplicamos el acumulador actual por 10
    add eax, edx             ; Sumamos el nuevo dígito convertido al acumulador
    
    inc ecx                  ; Movemos el puntero al siguiente carácter de la cadena
    jmp bucle                ; Repetimos el ciclo para el siguiente dígito

fin:
    cmp bl, -1               ; Comprobamos si el número original era negativo
    jne guardar              
    neg eax                  ; Si era negativo, aplicamos complemento a dos para volverlo negativo en EAX

guardar:
    mov [resultado], eax     ; Guardamos el número entero final listo en la variable 'resultado'

    ; --- Llamada al sistema para salir del programa (sys_exit) ---
    mov eax, 1               ; Syscall 1 = salir
    xor ebx, ebx             ; Código de salida 0 (éxito)
    int 0x80                 ; Interrupción del kernel
