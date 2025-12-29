BITS 16
ORG 0x7C00

start:
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    
    mov ax, 0x0003
    int 0x10
    
    mov si, msg
.print_loop:
    lodsb
    or al, al
    jz .done
    mov ah, 0x0E
    int 0x10
    jmp .print_loop
    
.done:
    cli
    hlt
    
msg db "Hello from my OS!", 0

times 510 - ($-$$) db 0
dw 0xAA55
