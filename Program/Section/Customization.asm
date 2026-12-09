CustomizationSection:
call Start1State
mov cl, "C"
mov [SectionText + 1], cl
mov cl, "u"
mov [SectionText + 2], cl
mov cl, "s"
mov [SectionText + 3], cl
mov cl, "t"
mov [SectionText + 4], cl
mov cl, "o"
mov [SectionText + 5], cl
mov cl, "m"
mov [SectionText + 6], cl
mov cl, "i"
mov [SectionText + 7], cl
mov cl, "z"
mov [SectionText + 8], cl
mov cl, "a"
mov [SectionText + 9], cl
mov cl, "t"
mov [SectionText + 10], cl
mov cl, "i"
mov [SectionText + 11], cl
mov cl, "o"
mov [SectionText + 12], cl
mov cl, "n"
mov [SectionText + 13], cl
mov cl, 0
mov [SectionText + 14], cl
mov [SectionText + 15], cl
mov [SectionText + 16], cl
mov [SectionText + 17], cl
mov [SectionText + 18], cl
mov [SectionText + 19], cl
mov [SectionText + 20], cl
call Addresator
mov cl, 0
mov [ProgramText + 1], cl
mov [ProgramText + 2], cl
mov [ProgramText + 3], cl
mov [ProgramText + 4], cl
mov [ProgramText + 5], cl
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
mov ax, 'из'
call PrintRegisterAX
mov ax, 'ац'
call PrintRegisterAX
mov ax, 'ия'
call PrintRegisterAX
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov ax, 'цв'
call PrintRegisterAX
mov bl, [ColorSHOW]
mov ax, 'ет'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'ка'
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
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'эк'
call PrintRegisterAX
mov ax, 'ра'
call PrintRegisterAX
mov ax, 'н '
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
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
cmp si, 3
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
jmp ColorProgram

.keyx1:
mov cx, ColorProgram
mov [Program], cx
jmp [Program]
.keyx2:
mov cx, CustomCursorProgram
mov [Program], cx
jmp [Program]
.keyx3:
mov cx, ScreenProgram
mov [Program], cx
jmp [Program]