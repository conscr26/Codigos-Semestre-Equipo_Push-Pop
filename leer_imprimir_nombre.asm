global _start

section .data
    msg_error1 db "Error fatal, faltan argumentos", 0A, 0
    msg_error2 db "Error: no se pudo abrir el archivo ", 0
    nombre     db "MiNombre"

section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 8              ; [ebp-4] = descriptor de archivo, [ebp-8] = contador i (0)

    ; if (argc < 2)
    cmp dword [ebp+4], 2
    jge abrir_archivo

    ; printf("Error fatal, faltan argumentos\n")
    push msg_error1
    call print_str
    add esp, 4
    jmp salir_error

abrir_archivo:
    ; archivo = fopen(argv[1], "w") -> sys_open (eax = 5), modo write/create
    mov eax, 5
    mov ebx, [ebp+12]       ; argv[1]
    mov ecx, 577            ; O_WRONLY | O_CREAT | O_TRUNC (0x241)
    mov edx, 420            ; Permisos 0644
    int 0x80

    mov [ebp-4], eax        ; Guardar descriptor de archivo
    test eax, eax
    js error_apertura

    ; Inicializar i = 0 ([ebp-8] = 0)
    mov dword [ebp-8], 0

ciclo_for:
    cmp dword [ebp-8], 8
    jge fin_ciclo

    ; putc(nombre[i], archivo) -> sys_write (eax = 4)
    mov eax, 4
    mov ebx, [ebp-4]        ; Descriptor
    
    ; Obtener la dirección de nombre[i]
    mov ecx, nombre
    add ecx, [ebp-8]        ; ecx apunta a nombre[i]
    
    mov edx, 1              ; Cantidad de bytes (1)
    int 0x80

    ; i++
    inc dword [ebp-8]
    jmp ciclo_for

fin_ciclo:
    ; fclose(archivo) -> sys_close (eax = 6)
    mov eax, 6
    mov ebx, [ebp-4]
    int 0x80
    jmp salir_exito

error_apertura:
    push msg_error2
    call print_str
    add esp, 4
    push dword [ebp+12]
    call print_str
    add esp, 4

salir_error:
    mov eax, 1
    mov ebx, 1
    int 0x80

salir_exito:
    mov eax, 1
    xor ebx, ebx
    int 0x80
