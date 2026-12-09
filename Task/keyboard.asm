WaitCheckClick:
mov ah, 00h
int 16h
ret
CheckClick:
mov bx, 0
.Loop:
mov cl, [TextCursor]
mov bl, [ColorSHOW]
call PrintRegisterCLNotCursorRight
mov ah, 11h
int 16h
jnz .Done
call [Takt]
inc bx
cmp bx, 60000
je .Exit
jmp .Loop
.Done:
mov cl, ' '
mov bl, [ColorSHOW]
call PrintRegisterCLNotCursorRight
mov ah, 10h
int 16h
cmp al, 0x1B
je StateJumpDec
ret
.Exit:
jmp Sleep