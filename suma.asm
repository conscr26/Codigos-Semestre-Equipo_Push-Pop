suma:
    ; --- Prólogo ---
    push ebp
    mov ebp, esp

    ; --- Reservar variables locales ---
    sub esp, 4                ; Reserva espacio en memoria

    ; --- Cuerpo de la función ---
    mov eax, [ebp + 8]
    mov ebx, [ebp + 12]
    add eax, ebx
    mov [ebp - 4], eax        ; Guarda el valor de la suma en c
    mov [ebp + 16], eax       ; Guarda el valor de retorno (VAL RET)

    ; --- Epílogo ---
    mov esp, ebp              ; Hace pop de todo lo de arriba
    pop ebp                   ; Recuperamos el valor de ebp, por si hay otra llamada
    ret
