PrintRegisterCL:
mov ah, 0x09
mov al, cl
mov bh, 0
mov cx, 1
int 0x10
call CursorRightOne
ret
PrintRegisterAX:
mov [AXVariable], ax
mov si, AXVariable
call PrintVariable
ret
PrintRegisterCLNotCursorRight:
mov ah, 0x09
mov al, cl
mov bh, 0
mov cx, 1
int 0x10
ret
PrintRegisterCLWholeScreen:
mov ah, 0x09
mov al, cl
mov bh, 0
mov cx, 2000
int 0x10
ret
PrintVariable:
.LoopVariable:
lodsb
cmp al, 0
je .ExitVariable
mov ah, 0x0E
mov bh, 0
int 0x10
jmp .LoopVariable
.ExitVariable:
ret
