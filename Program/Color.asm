ColorProgram:
call Start2State
mov cl, "C"
mov [ProgramText + 1], cl
mov cl, "o"
mov [ProgramText + 2], cl
mov cl, "l"
mov [ProgramText + 3], cl
mov cl, "o"
mov [ProgramText + 4], cl
mov cl, "r"
mov [ProgramText + 5], cl
mov cl, 0
mov [ProgramText + 6], cl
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
mov ax, 'цв'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'ет'
call PrintRegisterAX
mov dh, 2
mov dl, 2
call SetCursorCoordinates
mov ax, '-ф'
mov bl, [ColorSHOW]
call PrintRegisterAX
mov ax, 'он'
call PrintRegisterAX
mov dh, 3
mov dl, 2
call SetCursorCoordinates
mov ax, 'кр'
call PrintRegisterAX
mov ax, 'ас'
call PrintRegisterAX
mov ax, 'ны'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX
mov dh, 4
mov dl, 2
call SetCursorCoordinates
mov ax, 'си'
call PrintRegisterAX
mov ax, 'ни'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX

mov dh, 5
mov dl, 2
call SetCursorCoordinates
mov ax, 'зе'
call PrintRegisterAX
mov ax, 'лё'
call PrintRegisterAX
mov ax, 'ны'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX

mov dh, 6
mov dl, 2
call SetCursorCoordinates
mov ax, 'чё'
call PrintRegisterAX
mov ax, 'рн'
call PrintRegisterAX
mov ax, 'ый'
call PrintRegisterAX
mov dh, 7
mov dl, 2
call SetCursorCoordinates
mov ax, 'бе'
call PrintRegisterAX
mov ax, 'лы'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX



mov dh, 2
mov dl, 11
call SetCursorCoordinates
mov ax, '-п'
mov bl, [ColorSHOW]
call PrintRegisterAX
mov ax, 'ан'
call PrintRegisterAX
mov ax, 'ел'
call PrintRegisterAX
mov ax, 'ь '
call PrintRegisterAX
mov dh, 3
mov dl, 11
call SetCursorCoordinates
mov ax, 'кр'
call PrintRegisterAX
mov ax, 'ас'
call PrintRegisterAX
mov ax, 'ны'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX
mov dh, 4
mov dl, 11
call SetCursorCoordinates
mov ax, 'си'
call PrintRegisterAX
mov ax, 'ни'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX
mov dh, 5
mov dl, 11
call SetCursorCoordinates
mov ax, 'зе'
call PrintRegisterAX
mov ax, 'лё'
call PrintRegisterAX
mov ax, 'ны'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX

mov dh, 6
mov dl, 11
call SetCursorCoordinates
mov ax, 'чё'
call PrintRegisterAX
mov ax, 'рн'
call PrintRegisterAX
mov ax, 'ый'
call PrintRegisterAX
mov dh, 7
mov dl, 11
call SetCursorCoordinates
mov ax, 'бе'
call PrintRegisterAX
mov ax, 'лы'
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
.LoopInputx:

mov dh, 3
mov dl, 1
call SetCursorCoordinates
mov si, 1
.inputx:
call CheckClick
cmp al, 'w'
je .keywx
cmp al, 's'
je .keysx
cmp al, 'j'
je .keyjx
cmp al, 0x0D
je .keyx
jmp .inputx
.keyjx:
jmp .LoopInputc
.keysx:
cmp si, 5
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


.LoopInputc:
mov dh, 3
mov dl, 10
call SetCursorCoordinates
mov si, 1
.inputc:
call CheckClick
cmp al, 'w'
je .keywc
cmp al, 's'
je .keysc
cmp al, 'j'
je .keyjc
cmp al, 0x0D
je .keyc
jmp .inputc
.keyjc:
jmp .LoopInputx
.keysc:
cmp si, 5
je .inputc
inc si
call CursorDownOne
jmp .inputc
.keywc:
cmp si, 1
je .inputc
dec si
call CursorUpOne
jmp .inputc



.keyx:
cmp si, 1
je .keyx1
cmp si, 2
je .keyx2
cmp si, 3
je .keyx3
cmp si, 4
je .keyx4
cmp si, 5
je .keyx5
jmp [Program]

.keyx1:
call SetColorBackgroundRed
jmp [Program]
.keyx2:
call SetColorBackgroundBlue
jmp [Program]
.keyx3:
call SetColorBackgroundGreen
jmp [Program]
.keyx4:
call SetColorBackgroundBlack
jmp [Program]
.keyx5:
call SetColorBackgroundWhite
jmp [Program]

.keyc:
cmp si, 1
je .keyc1
cmp si, 2
je .keyc2
cmp si, 3
je .keyc3
cmp si, 4
je .keyc4
cmp si, 5
je .keyc5
jmp [Program]

.keyc1:
call SetColorTitlePanelRed
jmp [Program]
.keyc2:
call SetColorTitlePanelBlue
jmp [Program]
.keyc3:
call SetColorTitlePanelGreen
jmp [Program]
.keyc4:
call SetColorTitlePanelBlack
jmp [Program]
.keyc5:
call SetColorTitlePanelWhite
jmp [Program]

.key0:
jmp ExitInShel