Switch:
call FleshWrite
mov ax, 5301h
xor bx, bx
int 15h
mov ax, 5308h
mov bx, 0001h
mov cx, 0001h
int 15h
mov ax, 5307h
mov bx, 0001h
mov cx, 0003h
int 15h
cli
.loop:
hlt
jmp .loop
Sleep:
mov dh, 0
mov dl, 0
call SetCursorCoordinates
mov cl, ' '
mov bl, 0x00
Call PrintRegisterCLWholeScreen
mov ah, 00h
int 16h
jmp ExitInProgram
Restart:
mov dh, 0
mov dl, 0
call SetCursorCoordinates
mov cl, ' '
mov bl, 0x0F
Call PrintRegisterCLWholeScreen
mov cl, 'п'
call PrintRegisterCL
mov cl, 'е'
call PrintRegisterCL
mov cl, 'р'
call PrintRegisterCL
mov cl, 'е'
call PrintRegisterCL
mov cl, 'з'
call PrintRegisterCL
mov cl, 'а'
call PrintRegisterCL
mov cl, 'г'
call PrintRegisterCL
mov cl, 'р'
call PrintRegisterCL
mov cl, 'у'
call PrintRegisterCL
mov cl, 'з'
call PrintRegisterCL
mov cl, 'к'
call PrintRegisterCL
mov cl, 'а'
call PrintRegisterCL
mov cl, '.'
call PrintRegisterCL
mov cl, '.'
call PrintRegisterCL
mov cl, '.'
call PrintRegisterCL
jmp 0FFFFh:0000h
; Блятья  не понимаю что тут не так. либо сломан сам терминал либо этот файл.
; Я просто снёс всё нахуй и отстроил заного. всё работает.
ExitInShel:
mov cx, [Shel]
mov [Program], cx
jmp [Program]
ExitInProgram:
jmp [Program]
; круто, я потерял крупную обнову но эти коментарии остались, я думал что добавил их не так рано. 
Stop:
mov dh, 0
mov dl, 0
call SetCursorCoordinates
mov cl, ' '
mov bl, 0x00
Call PrintRegisterCLWholeScreen
call CheckClick
jmp ExitInProgram
StartState:
mov cl, 0
mov [StateVariable], cl
ret
Start0State:
mov cl, 1
mov [StateVariable], cl
ret
Start1State:
mov cl, 2
mov [StateVariable], cl
ret
Start2State:
mov cl, 3
mov [StateVariable], cl
ret


; вот эти куски кода написаны в VAriable а не в State.
StateJumpInc:
mov cl, [StateVariable]
cmp cl, 3
je .Exit
inc cl
mov [StateVariable], cl
.Exit:
call StateCMP
ret
StateJumpDec:
mov cl, [StateVariable]
cmp cl, 1
je .Exit
cmp cl, 0
je .Exit0
Dec cl
mov [StateVariable], cl
.Exit:
call StateCMP
.Exit0:
ret
StateCMP:
mov cl, [StateVariable]
cmp cl, 0
jne .skip0
jmp Password
.skip0:
mov cl, [StateVariable]
cmp cl, 1
jne .skip1
jmp [Shel]
.skip1:
cmp cl, 2
jne .skip2
jmp [SectionVariable]
.skip2:
cmp cl, 3
jne .skip3
jmp [Program]
.skip3:
ret