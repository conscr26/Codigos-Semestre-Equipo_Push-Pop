global arreglo_primo
extern es_primo

section .text
arreglo_primo:
    ; --- Prólogo ---
    push ebp
    mov ebp, esp
    sub esp, 4                ; Reservar espacio para la variable local i

    mov dword [ebp - 4], 0    ; i = 0 (variable local en [ebp - 4])

.begin_while:
    ; --- Condición del bucle: i < n ---
    mov eax, [ebp - 4]        ; Cargar i
    mov ecx, [ebp + 12]       ; Cargar n (tamaño del arreglo)
    cmp eax, ecx              ; ¿i >= n?
    jge .end                  ; Si i es mayor o igual a n, terminamos el bucle

    ; --- Calcular dirección de arr[i] ---
    mov edx, [ebp + 8]        ; EDX = dirección base de arr
    mov eax, [ebp - 4]        ; EAX = i
    imul eax, eax, 4          ; EAX = i * 4 (cada entero ocupa 4 bytes)
    add edx, eax              ; EDX = &arr[i]
    mov ecx, [edx]            ; ECX = valor de arr[i]

    ; --- Llamada a es_primo(arr[i]) ---
    sub esp, 4                ; Reservar espacio para el valor de retorno/parámetro
    mov [esp], ecx            ; Pasar arr[i] como argumento
    call es_primo             ; Llamar a la función es_primo
    add esp, 4                ; Limpiar parámetro de la pila

    ; --- Preparar siguiente iteración ---
    mov eax, [ebp - 4]        ; Cargar i
    inc eax                   ; i++
    mov [ebp - 4], eax        ; Actualizar valor de i
    jmp .begin_while          ; Repetir bucle

.end:
    ; --- Epílogo ---
    mov esp, ebp
    pop ebp
    ret
