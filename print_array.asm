extern print_int
extern print_str
extern print_ln

section .data
    str1 db ", ", 0          ; Cadena separadora con coma y espacio

section .text
    global print_array

; Argumentos y registros:
; [ebp + 8]  = &a (dirección base del arreglo)
; [ebp + 12] = t (tamaño del arreglo)
; esi = i (índice del bucle)
; ebx = a

print_array:
    ; --- Prólogo ---
    push ebp
    mov ebp, esp
    push esi
    push ebx

    ; --- Inicialización ---
    mov esi, 0                ; i = 0
    mov ebx, [ebp + 8]        ; ebx = &a

.begin_print:
    ; --- Condición: i < t ---
    cmp esi, [ebp + 12]       ; ¿i >= t?
    jge .end_print            ; Si es mayor o igual, terminamos el bucle

    ; --- Calcular dirección de a[i] ---
    mov eax, 4                ; Cada entero ocupa 4 bytes
    mul esi                   ; EAX = i * 4 (desplazamiento)

    mov ecx, [ebp + 8]        
    add ecx, eax              ; ECX = &a[i]

    ; --- Llamar a print_int(a[i]) ---
    push dword [ecx]          ; Pasamos el valor almacenado en a[i]
    call print_int
    add esp, 4                ; Limpiamos el parámetro de la pila

    ; --- Llamar a print_str(", ") ---
    push dword 2              ; Longitud de la cadena separadora
    push dword str1           ; Dirección de la cadena ", "
    call print_str
    add esp, 8                ; Limpiamos los 2 parámetros de la pila

    ; --- Incrementar i y repetir ---
    inc esi                   ; i = i + 1
    jmp .begin_print

.end_print:
    call print_ln             ; Imprime un salto de línea al finalizar

    ; --- Epílogo ---
    pop ebx
    pop esi
    mov esp, ebp
    pop ebp
    ret
