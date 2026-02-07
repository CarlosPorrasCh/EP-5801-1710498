[BITS 64]

section .data

section .text
global print_str

print_str:
    ; Argumentos recibidos:
    ; RDI = dirección del primer byte del string
    ; RSI = tamaño del string

    ; Guardamos los argumentos en registros temporales
    MOV R8, RDI     ; R8 = dirección del primer byte del string
    MOV R9, RSI     ; R9 = tamaño del string

    ; Inicializacion del contador a 0
    XOR R10, R10

loop:
    CMP R10, R9
    JZ end

    ; Configuracion de syscall
    MOV RAX, 1      ; ID sys_write
    MOV RDI, 1      ; File descriptor = 1 (stdout)
    MOV RDX, 1      ; Cantidad de bytes a imprimir (1)
    
    ; Direccion del byte a imprimir (DIR. BASE + INDICE)
    MOV RSI, R8     ; Asignacion de DIR. BASE
    ADD RSI, R10    ; Sumamos el indice actual
    
    ; Llamada al kernel
    syscall
    
    ; Incrementamos el contador
    ADD R10, 1          

    JMP loop
end:
    ret