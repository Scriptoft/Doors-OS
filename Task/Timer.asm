TMKS:
mov ah, 86h
mov cx, 0000h
mov dx, 0001h
int 15h
ret
TMLS:
mov ah, 86h
mov cx, 0000h
mov dx, 03E8h
int 15h
ret
TS:
mov ax, 8600h
mov cx, 000Fh
mov dx, 4240h
int 15h
ret
TM:
mov ah, 86h
mov cx, 0393h
mov dx, 8700h
int 15h
ret