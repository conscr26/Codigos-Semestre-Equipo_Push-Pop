global str_rev
extern str_len

section .text
; --- Parámetros y Retorno ---
; @param str [ebp + 8]
; Invierte la cadena directamente en su localidad de memoria

str_rev:
    ; --- Prólogo ---
    push ebp                  ; Guardar el frame pointer anterior
    mov ebp, esp              ; Establecer el nuevo frame pointer
    push esi                  ; Preservar el registro ESI
    sub esp, 16               ; Reservar 16 bytes para variables locales (tmp, right, left, len)

    ; --- len = str_len(str) ---
    push dword [ebp + 8]      ; Pasar parámetro 'str' a la función strlen
    call str_len              ; Llamar a strlen
    mov [ebp - 8], eax        ; Guardar el resultado 'len' en [ebp - 8]

    ; --- Inicialización de variables ---
    mov dword [ebp - 12], 0   ; left = 0 (en [ebp - 12])
    mov eax, [ebp - 8]        ; Cargar 'len'
    dec eax                   ; eax = len - 1
    mov [ebp - 16], eax       ; right = len - 1 (en [ebp - 16])
    mov esi, [ebp + 8]        ; esi = dirección base de &str

.start:
    ; --- Evaluar condición: left < right ---
    mov eax, [ebp - 12]       ; eax = left
    mov ebx, [ebp - 16]       ; ebx = right
    cmp eax, ebx              ; Comparar left con right
    jge .end                  ; Si left >= right, terminar el bucle

    ; --- Intercambio de caracteres (tmp = str[left], str[left] = str[right], str[right] = tmp) ---
    mov cl, [esi + eax]       ; cl = str[left] (caracter temporal 1)
    mov ch, [esi + ebx]       ; ch = str[right] (caracter temporal 2)
    mov [esi + eax], ch       ; str[left] = str[right]
    mov [esi + ebx], cl       ; str[right] = cl (antiguo str[left])

    ; --- Incrementar left y decrementar right ---
    inc dword [ebp - 12]      ; left = left + 1
    dec dword [ebp - 16]      ; right = right - 1
    jmp .start                ; Repetir el ciclo

.end:
    ; --- Epílogo ---
    add esp, 16               ; Liberar espacio de variables locales
    pop esi                   ; Restaurar ESI
    mov esp, ebp              ; Restaurar puntero de pila
    pop ebp                   ; Restaurar EBP
    ret                       ; Retornar de la función
