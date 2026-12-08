section .data
    numero dd -123          ; Número de ejemplo que queremos convertir a cadena

section .bss
    buffer resb 12          ; Espacio reservado en memoria para guardar el texto resultante

section .text
    global _start

_start:
    mov eax, [numero]       ; Cargamos el número entero en el registro EAX
    mov edi, buffer + 11    ; Apuntamos al final del búfer para llenar la cadena de atrás hacia adelante
    mov byte [edi], 0       ; Colocamos un terminador nulo (fin de cadena) al final
    
    mov bl, 0               ; Bandera para el signo: 0 = positivo, 1 = negativo
    cmp eax, 0
    jge convertir           ; Si el número es mayor o igual a 0, saltamos a la conversión
    
    mov bl, 1               ; Si es menor a 0, encendemos la bandera de negativo
    neg eax                 ; Volvemos el número positivo para poder operar con él (divisiones)

convertir:
    mov ecx, 10             ; Preparamos el divisor 10 en el registro ECX

bucle_division:
    xor edx, edx            ; Limpiamos EDX antes de hacer la división (EDX:EAX / 10)
    div ecx                 ; Dividimos: EAX se queda con el cociente y EDX con el residuo (dígito)
    
    add dl, '0'             ; Convertimos el dígito numérico a su carácter ASCII sumándole 48 ('0')
    dec edi                 ; Retrocedemos una posición en el búfer de memoria
    mov [edi], dl           ; Guardamos el carácter del dígito en el búfer
    
    cmp eax, 0              ; ¿Ya terminamos de procesar todos los dígitos?
    jg bucle_division       ; Si el cociente en EAX sigue siendo mayor a 0, repetimos el ciclo

verificar_signo:
    cmp bl, 1               ; ¿El número original era negativo?
    jne fin_conversion      ; Si no era negativo, saltamos al final
    
    dec edi                 ; Retrocedemos otra posición en el búfer
    mov byte [edi], '-'     ; Colocamos el signo menos '-' al inicio de la cadena

fin_conversion:
    ; Nota: En este punto, el registro EDI apunta exactamente al inicio de la cadena generada en el búfer.
    
    ; --- Llamada al sistema para salir del programa (sys_exit) ---
    mov eax, 1              ; Número de syscall para salir (sys_exit)
    xor ebx, ebx            ; Código de salida 0 (sin errores)
    int 0x80                ; Interrupción del kernel para finalizar
