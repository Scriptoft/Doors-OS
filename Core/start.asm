org 0x7C00
align 4
db "DoorsFS" 
dw 0x0100
dw 512
db 10
db 0
dd 0
dd 204800
dd 2
start:
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7C00
mov ah, 0x02
mov al, 50      ; 50 умножит 512 = 25 600 байт
mov ch, 0
mov dh, 0
mov cl, 2
mov bx, 0x8000
int 0x13
mov cl, 1
jmp 0x0000:0x8000
Tester db 0
times 510-($-$$) db 0
dw 0xaa55