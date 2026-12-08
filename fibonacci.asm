; Función recursiva: Fibonacci (num)
; Casos:
; if (num == 0) return 0;
; if (num == 1) return 1;
; return Fibonacci (num - 1) + Fibonacci (num - 2);

Fibonacci:
    push ebp            ; guarda el ebp anterior (prólogo de la función)
    mov ebp, esp        ; movemos el puntero a la cima de la pila
    sub esp, 4          ; reserva el espacio para la variable local en la memoria

    mov eax, [ebp + 12] ; carga el parámetro "num" de la pila al eax

; Caso base 1 : verificar si num == 0
    cmp eax, 0          ; compara num con 0
    jnz .if_2           ; si no es cero, salta al siguiente caso
    mov eax, 0          ; retorna 0 (lo guarda en el eax)
    jmp .fin            ; salta al final

.if_2:
; Caso base 2 : verificar si num == 1
    cmp eax, 1          ; compara num con 1
    jne .recursivo      ; si no es 1, salta a la sección recursiva
    mov eax, 1          ; retorna 1 (lo guarda en el eax)
    jmp .fin            ; salta al final

.recursivo:
; Caso recursivo: Fibonacci (num - 1) + Fibonacci (num - 2)

; Primera llamada : Fibonacci (num - 1)
    dec eax             ; decrementa eax para obtener (num - 1)
    push eax            ; coloca el valor en la pila (num - 1)
    call Fibonacci      ; llama a la función
    add esp, 4          ; limpia el espacio (argumento) en la pila

    mov ebx, eax        ; guarda temporalmente el resultado en ebx

; Segunda llamada : Fibonacci (num - 2)
    mov eax, [ebp + 12] ; carga nuevamente el "num" original de la pila
    sub eax, 2          ; resta 2 para obtener (num - 2)
    push eax            ; coloca el argumento (valor) en la pila
    call Fibonacci      ; llama a la función
    add esp, 4          ; limpia el argumento de la pila

; Suma de resultados
    add eax, ebx        ; eax = Fibonacci (num - 2) + Fibonacci (num - 1)

.fin:
; Epílogo de la función:
    mov esp, ebp        ; restaura el puntero de la pila
    pop ebp             ; restaura el ebp anterior
    ret                 ; fin
