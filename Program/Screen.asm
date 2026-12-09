ScreenProgram:
call Start2State
mov cl, "S"
mov [ProgramText + 1], cl
mov cl, "c"
mov [ProgramText + 2], cl
mov cl, "r"
mov [ProgramText + 3], cl
mov cl, "e"
mov [ProgramText + 4], cl
mov cl, "e"
mov [ProgramText + 5], cl
mov cl, "n"
mov [ProgramText + 5], cl
mov cl, 0
mov [ProgramText + 7], cl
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
mov dl, 2
call SetCursorCoordinates
mov ax, 'эк'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'ра'
call PrintRegisterAX
mov ax, 'н '
call PrintRegisterAX
mov dh, 2
mov dl, 2
call SetCursorCoordinates
mov ax, 'яр'
mov bl, [ColorSHOW]
call PrintRegisterAX
mov ax, 'ко'
call PrintRegisterAX
mov dh, 3
mov dl, 2
call SetCursorCoordinates
mov ax, 'ср'
call PrintRegisterAX
mov ax, 'ед'
call PrintRegisterAX
mov ax, 'не'
call PrintRegisterAX
mov dh, 4
mov dl, 2
call SetCursorCoordinates
mov ax, 'ту'
call PrintRegisterAX
mov ax, 'ск'
call PrintRegisterAX
mov ax, 'ло'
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
.LoopInputx:

mov dh, 2
mov dl, 1
call SetCursorCoordinates
mov si, 1
.inputx:
call CheckClick
cmp al, 'w'
je .keywx
cmp al, 's'
je .keysx
cmp al, 0x0D
je .keyx
jmp .inputx
.keysx:
cmp si, 3
je .inputx
inc si
call CursorDownOne
jmp .inputx
.keywx:
cmp si, 1
je .inputx
dec si
call CursorUpOne
jmp .inputx




.keyx:
cmp si, 1
je .keyx1
cmp si, 2
je .keyx2
cmp si, 3
je .keyx3
jmp [Program]

.keyx1:
call LightColor
jmp [Program]
.keyx2:
call NormalColor
jmp [Program]
.keyx3:
call DarkColor
jmp [Program]
