CustomCursorProgram:
call Start2State
mov cl, "C"
mov [ProgramText + 1], cl
mov cl, "u"
mov [ProgramText + 2], cl
mov cl, "s"
mov [ProgramText + 3], cl
mov cl, "t"
mov [ProgramText + 4], cl
mov cl, "o"
mov [ProgramText + 5], cl
mov cl, "m"
mov [ProgramText + 6], cl
mov cl, "C"
mov [ProgramText + 7], cl
mov cl, "u"
mov [ProgramText + 8], cl
mov cl, "r"
mov [ProgramText + 9], cl
mov cl, "s"
mov [ProgramText + 10], cl
mov cl, "o"
mov [ProgramText + 11], cl
mov cl, "r"
mov [ProgramText + 12], cl
mov cl, 0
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
mov ax, 'ка'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'ст'
call PrintRegisterAX
mov ax, 'ом'
call PrintRegisterAX
mov ax, 'ны'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX
mov ax, 'ку'
call PrintRegisterAX
mov ax, 'рс'
call PrintRegisterAX
mov ax, 'ор'
call PrintRegisterAX
call CursorRightOne
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov ax, 'не'
mov bl, [ColorSHOW]
call PrintRegisterAX
mov ax, 'ви'
call PrintRegisterAX
mov ax, 'де'
call PrintRegisterAX
mov ax, 'мы'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'че'
call PrintRegisterAX
mov ax, 'рт'
call PrintRegisterAX
mov ax, 'ой'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'бо'
call PrintRegisterAX
mov ax, 'ль'
call PrintRegisterAX
mov ax, 'шо'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'те'
call PrintRegisterAX
mov ax, 'кс'
call PrintRegisterAX
mov ax, 'то'
call PrintRegisterAX
mov ax, 'вы'
call PrintRegisterAX
mov ax, 'й '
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
.input1:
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
call CursorDel
jmp [Program]
.keyx2:
call CursorMini
jmp [Program]
.keyx3:
call CursorBig
jmp [Program]
.keyx4:
call CursorText
jmp [Program]
.key0:
jmp ExitInShel