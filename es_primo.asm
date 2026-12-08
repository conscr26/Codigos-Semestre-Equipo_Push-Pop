section .text
global es_primo

es_primo:
    ; --- Prólogo ---
    push ebp
    mov ebp, esp
    sub esp, 8                ; Reservar espacio para variables locales
    mov [ebp - 4], esi        ; Guardar el registro ESI en la pila

    ; --- Validación inicial: Si n <= 1, no es primo ---
    mov eax, [ebp + 12]       ; Cargar el número n en EAX
    cmp eax, 1                ; Comparar n con 1
    jle .no_es_primo          ; Si es menor o igual a 1, salta a falso

    mov esi, 2                ; Inicializamos nuestro divisor en esi = 2

.begin_while:
    ; --- Optimización de parada: si divisor > (n / 2), entonces es primo ---
    mov eax, [ebp + 12]       ; Cargar n
    xor edx, edx              ; Limpiar EDX para división
    mov ecx, 2                
    idiv ecx                  ; EAX = n / 2
    cmp esi, eax              ; ¿divisor > n / 2?
    jg .ret_true              ; Si ya pasamos la mitad, el número es primo

    ; --- División para comprobar residuo: n % divisor ---
    mov eax, [ebp + 12]       ; Cargar n
    xor edx, edx              ; Limpiar EDX
    idiv esi                  ; EDX:EAX / esi -> EDX guarda el residuo (MOD)

    mov [ebp - 8], edx        ; Guardar el residuo temporalmente
    cmp dword [ebp - 8], 0    ; ¿El residuo es 0?
    je .ret_false             ; Si es 0, significa que es divisible, por lo tanto NO es primo

    inc esi                   ; Incrementar el divisor (esi++)
    jmp .begin_while          ; Repetir el ciclo

.ret_false:
    ; --- Retornar Falso (0) ---
    mov dword [ebp + 8], 0    ; Escribir 0 en el espacio de retorno
    jmp .end

.ret_true:
    ; --- Retornar Verdadero (1) ---
    mov dword [ebp + 8], 1    ; Escribir 1 en el espacio de retorno

.end:
    ; --- Epílogo ---
    mov esi, [ebp - 4]        ; Restaurar ESI
    mov esp, ebp              ; Restaurar puntero de pila
    pop ebp                   ; Restaurar EBP
    ret
