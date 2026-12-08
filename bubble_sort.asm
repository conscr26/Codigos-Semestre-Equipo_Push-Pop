; Bubble Sort en ensamblador:
; a = [ebp + 8]  /  n = [ebp + 12]

bubble_sort:
    push ebp                 ; Guarda el ebp anterior (prólogo de la función)
    mov ebp, esp             ; Actualiza el puntero de la pila
    push edi                 ; Preserva el registro edi en la pila
    push esi                 ; Preserva el registro esi (lo usaremos para el ciclo externo 'i')
    push ebx                 ; Preserva el registro ebx (lo usaremos para la base del arreglo)

    ; --- Ciclo externo ---
    mov esi, 0               ; i = 0 (iniciamos el contador del ciclo externo)
    mov edx, [ebp + 12]      ; Cargamos 'n' (tamaño del arreglo) en edx
    dec edx                  ; edx = n - 1 (límite máximo del ciclo externo)

.begin_w1:
    mov ebx, [ebp + 8]       ; ebx = &a (dirección base del arreglo)
    cmp esi, edx             ; Comparamos i con (n - 1)
    jge .end_w1              ; Si i >= n - 1, terminamos el ordenamiento del arreglo

    mov edi, 0               ; j = 0 (reiniciamos el índice del ciclo interno para cada pasada)
    mov ecx, edx             ; Copiamos n - 1 a ecx
    sub ecx, esi             ; t3 = (n - 1) - i (reducimos el límite del ciclo interno por cada vuelta de i)

.begin_w2:
    cmp edi, ecx             ; Comparamos j con el límite actual (n - 1 - i)
    jge .end_w2              ; Si j >= límite, salimos del ciclo interno y regresamos al externo

    ; --- Calcular desplazamiento para a[j] y a[j + 1] ---
    mov eax, 4               ; Cada elemento entero ocupa 4 bytes en memoria
    mul edi                  ; Multiplicamos 4 por el índice j (eax = j * 4)
    
    mov edx, [ebp + 8]       ; Cargamos la dirección base del arreglo a edx
    add edx, eax             ; Sumamos el desplazamiento para apuntar exactamente a a[j]
    
    mov eax, [edx]           ; eax = a[j] (cargamos el elemento actual)
    mov ebx, [edx + 4]       ; ebx = a[j + 1] (cargamos el elemento siguiente)
    
    cmp eax, ebx             ; Comparamos a[j] con a[j + 1]
    jle .no_swap             ; Si a[j] es menor o igual, no intercambiamos nada

    ; --- Intercambio (Swap) si a[j] > a[j + 1] ---
    mov [edx], ebx           ; Guardamos el valor menor en a[j]
    mov [edx + 4], eax       ; Guardamos el valor mayor en a[j + 1]

.no_swap:
    inc edi                  ; Incrementamos j (j++) para pasar al siguiente elemento
    jmp .begin_w2            ; Saltamos de regreso al inicio del ciclo interno

.end_w2:
    inc esi                  ; Incrementamos i (i++) para pasar a la siguiente pasada general
    mov edx, [ebp + 12]      ; Volvemos a cargar n en edx
    dec edx                  ; Actualizamos n - 1
    jmp .begin_w1            ; Saltamos de regreso al inicio del ciclo externo

.end_w1:
    ; --- Epílogo de la función ---
    pop ebx                  ; Restauramos el valor original de ebx
    pop esi                  ; Restauramos el valor original de esi
    pop edi                  ; Restauramos el valor original de edi
    mov esp, ebp             ; Restauramos el apuntador de la pila
    pop ebp                  ; Restauramos el ebp anterior
    ret                      ; Fin de la función y retorno al programa principal
