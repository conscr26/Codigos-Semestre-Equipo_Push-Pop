global _start

section .data
    msg_error1 db "Error: Faltan argumentos", 10, 0
    msg_error2 db "Error al abrir el archivo :(", 10, 0
    espacio db " ", 0
    nueva_linea db 10, 0

section .bss
    buffer resb 1    
    num_buf resb 12      

section .text

_start:

    push ebp
    mov ebp, esp
    sub esp, 20          

    ; Validar que se reciba el nombre del archivo
    cmp dword [ebp + 4], 2
    jl .error_1

    ; Abrir archivo en modo lectura
    mov eax, 5
    mov ebx, [ebp + 12]    
    mov ecx, 0              
    mov edx, 0
    int 0x80

    mov [ebp - 4], eax      
    test eax, eax
    js .error_apertura      

    ; Inicializar contadores a cero
        ; [ebp - 8]  -> Contactor de líneas
        ; [ebp - 12] -> Contador de palabras
        ; [ebp - 16] -> Contador de caracteres
    mov dword [ebp - 8], 0  
    mov dword [ebp - 12], 0
    mov dword [ebp - 16], 0

; Bucle para leer
.ciclo_lectura:

    ; Leer 1 byte
    mov eax, 3
    mov ebx, [ebp - 4]      
    mov ecx, buffer        
    mov edx, 1              
    int 0x80

    ; Error o fin de lectura
    test eax, eax
    js .fin_ciclo_lectura  
    jz .fin_ciclo_lectura  

    ; Procesar carácter leído
    mov bl, [buffer]

    ; Línea
    cmp bl, 10              
    je .caso_linea

    ; Espacio
    cmp bl, 32              
    je .caso_espacio

    ; Tabulación
    cmp bl, 9              
    je .caso_espacio

    jmp .case_default

.caso_linea:
    inc dword [ebp - 8]    
    inc dword [ebp - 12]    
    inc dword [ebp - 16]    
    jmp .ciclo_lectura

.caso_espacio:
    inc dword [ebp - 12]    
    inc dword [ebp - 16]    
    jmp .ciclo_lectura

.case_default:
    inc dword [ebp - 16]    
    jmp .ciclo_lectura

; Funciones: print_str, str_len, str_write, print_int
print_str:
    push ebx
    push ecx
    push edx
    mov ecx, eax
    xor edx, edx

.str_len:
    cmp byte [ecx + edx], 0
    je .str_write
    inc edx
    jmp .str_len

.str_write:
    mov eax, 4              
    mov ebx, 1              
    int 0x80

    pop edx
    pop ecx
    pop ebx
    ret

print_int:
    push eax
    push ebx
    push ecx
    push edx

    mov ecx, num_buf + 11
    mov byte [ecx], 0      
    mov ebx, 10
