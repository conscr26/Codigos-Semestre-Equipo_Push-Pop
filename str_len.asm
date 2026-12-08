global str_len

section .text
; --- Parámetros y Retorno ---
; @param str [ebp + 8]
; @return len en eax

str_len:
    ; --- Prólogo ---
    push ebp                  ; Guardar el frame pointer anterior
    mov ebp, esp              ; Establecer el nuevo frame pointer
    push esi                  ; Preservar el registro ESI
    sub esp, 4                ; Reservar espacio para la variable local 'len' (int len)

    ; --- Inicialización ---
    mov dword [ebp - 8], 0    ; len = 0
    mov esi, [ebp + 8]        ; esi = dirección base de &str

.start:
    ; --- Evaluar condición: str[len] != '\0' ---
    mov eax, [ebp - 8]        ; Cargar el valor actual de 'len'
    add eax, esi              ; Calcular dirección: esi + len
    cmp byte [eax], '\0'      ; Comparar el carácter actual con el nulo ('\0')
    je .end                   ; Si es igual a '\0', salir del bucle

    ; --- Cuerpo del bucle ---
    inc dword [ebp - 8]       ; len = len + 1
    jmp .start                ; Volver al inicio del bucle

.end:
    ; --- Retorno de valor ---
    mov eax, [ebp - 8]        ; Cargar 'len' en EAX (registro de retorno)

    ; --- Epílogo ---
    add esp, 4                ; Liberar variable local (contrario a sub esp, 4)
    pop esi                   ; Restaurar ESI (contrario a push esi)
    mov esp, ebp              ; Restaurar puntero de pila (contrario a mov ebp, esp)
    pop ebp                   ; Restaurar EBP (contrario a push ebp)
    ret                       ; Retornar a la función llamadora
