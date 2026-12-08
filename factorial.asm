; Función recursiva: Factorial (num)
; Caso base cuando num==0 o num==1 : if (num==0 || num==1) return 1;
; Recursión: return num * Factorial (num - 1)

Factorial:
    push ebp            ; guarda el ebp anterior (prólogo de la función)
    mov ebp, esp        ; actualiza el puntero a la cima de la pila
    sub esp, 4          ; reserva el espacio para la variable local

    mov eax, [ebp + 12] ; carga el parámetro "num" de la pila al eax

; Caso base: verificar si num <= 1 (para 0! y 1!)
    cmp eax, 1          ; compara num con 1
    jle .Caso_base      ; si es menor o igual salta al caso base

; Caso recursivo: num * Factorial (num - 1)
    push eax            ; guarda temporalmente el "num" actual en la pila
    dec eax             ; decrementa eax para obtener (num - 1)
    push eax            ; coloca el argumento (num - 1) en la pila para la llamada
    call Factorial      ; llama a la función (resultado queda en eax)
    add esp, 4          ; limpia el argumento (num - 1) de la pila

; Como eax = Factorial (num - 1) en este punto
    pop ecx             ; recupera el "num" original que guardamos en la pila en ecx

    imul eax, ecx       ; multiplica: eax (factorial de num - 1) * ecx (num actual)

    jmp .fin            ; salta al final

.Caso_base:
    mov eax, 1          ; retorna el 1 (lo guarda en eax)

.fin:
; Epílogo de la función:
    mov esp, ebp        ; restaura el apuntador de la pila
    pop ebp             ; restaura el ebp anterior
    ret                 ; fin
