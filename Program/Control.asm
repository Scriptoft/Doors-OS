ControlProgram:
call Start2State
mov cl, "C"
mov [ProgramText + 1], cl
mov cl, "o"
mov [ProgramText + 2], cl
mov cl, "n"
mov [ProgramText + 3], cl
mov cl, "t"
mov [ProgramText + 4], cl
mov cl, "r"
mov [ProgramText + 5], cl
mov cl, "o"
mov [ProgramText + 6], cl
mov cl, "l"
mov [ProgramText + 7], cl
mov cl, 0
mov [ProgramText + 8], cl
mov [ProgramText + 9], cl
mov [ProgramText + 10], cl
mov [ProgramText + 11], cl
mov [ProgramText + 12], cl
mov [ProgramText + 13], cl
mov [ProgramText + 14], cl
mov [ProgramText + 15], cl
mov [ProgramText + 16], cl
mov [ProgramText + 17], cl
mov [ProgramText + 18], cl
mov [ProgramText + 19], cl
mov [ProgramText + 20], cl
call Addresator
.Loop:
call Interface
mov dh, 0
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov ax, 'уп'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'ра'
call PrintRegisterAX
mov ax, 'вл'
call PrintRegisterAX
mov ax, 'ен'
call PrintRegisterAX
mov ax, 'ие'
call PrintRegisterAX
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov ax, 'вы'
mov bl, [ColorSHOW]
call PrintRegisterAX
mov ax, 'кл'
call PrintRegisterAX
mov ax, 'юч'
call PrintRegisterAX
mov ax, 'ит'
call PrintRegisterAX
mov ax, 'ь '
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'пе'
call PrintRegisterAX
mov ax, 'ре'
call PrintRegisterAX
mov ax, 'за'
call PrintRegisterAX
mov ax, 'гр'
call PrintRegisterAX
mov ax, 'уз'
call PrintRegisterAX
mov ax, 'ка'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'сп'
call PrintRegisterAX
mov ax, 'ат'
call PrintRegisterAX
mov ax, 'ь '
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'бл'
call PrintRegisterAX
mov ax, 'ок'
call PrintRegisterAX
mov ax, 'ир'
call PrintRegisterAX
mov ax, 'ов'
call PrintRegisterAX
mov ax, 'ат'
call PrintRegisterAX
mov ax, 'ь '
call PrintRegisterAX
mov dh, 22
mov dl, 2
call SetCursorCoordinates
mov ax, 'вы'
call PrintRegisterAX
mov ax, 'бе'
call PrintRegisterAX
mov ax, 'ри'
call PrintRegisterAX
mov ax, 'те'
call PrintRegisterAX
mov ax, ' н'
call PrintRegisterAX
mov ax, 'уж'
call PrintRegisterAX
mov ax, 'ны'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX
mov ax, 'пу'
call PrintRegisterAX
mov ax, 'нк'
call PrintRegisterAX
mov ax, 'т.'
call PrintRegisterAX
.LoopInput:
mov dh, 2
mov dl, 1
call SetCursorCoordinates
mov si, 1
.input:
call CheckClick
cmp al, 'w'
je .keyw
cmp al, 's'
je .keys
cmp al, 0x0D
je .keyx
jmp .input
.keys:
cmp si, 4
je .input
inc si
call CursorDownOne
jmp .input
.keyw:
cmp si, 1
je .input
dec si
call CursorUpOne
jmp .input
.keyx:
cmp si, 1
je .keyx1
cmp si, 2
je .keyx2
cmp si, 3
je .keyx3
cmp si, 4
je .keyx4
jmp [Program]

.keyx1:
call Switch
jmp [Program]
.keyx2:
call Restart
jmp [Program]
.keyx3:
call Sleep
jmp [Program]
.keyx4:
mov cx, Password
mov [Program], cx
mov cx, Password
mov [Shel], cx
jmp [Program]

.key0:
jmp ExitInShel