ToolsSection:
call Start1State
mov cl, "T"
mov [SectionText + 1], cl
mov cl, "o"
mov [SectionText + 2], cl
mov cl, "o"
mov [SectionText + 3], cl
mov cl, "l"
mov [SectionText + 4], cl
mov cl, "s"
mov [SectionText + 5], cl
mov cl, 0
mov [SectionText + 6], cl
mov [SectionText + 7], cl
mov [SectionText + 8], cl
mov [SectionText + 9], cl
mov [SectionText + 10], cl
mov [SectionText + 11], cl
mov [SectionText + 12], cl
mov [SectionText + 13], cl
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
mov ax, 'ин'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'ст'
call PrintRegisterAX
mov ax, 'ру'
call PrintRegisterAX
mov ax, 'ме'
call PrintRegisterAX
mov ax, 'нт'
call PrintRegisterAX
mov ax, 'ы '
call PrintRegisterAX
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov ax, 'уп'
call PrintRegisterAX
mov bl, [ColorSHOW]
mov ax, 'ра'
call PrintRegisterAX
mov ax, 'вл'
call PrintRegisterAX
mov ax, 'ен'
call PrintRegisterAX
mov ax, 'ие'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'о '
call PrintRegisterAX
mov ax, 'си'
call PrintRegisterAX
mov ax, 'cт'
call PrintRegisterAX
mov ax, 'ем'
call PrintRegisterAX
mov ax, 'е '
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'те'
call PrintRegisterAX
mov ax, 'рм'
call PrintRegisterAX
mov ax, 'ин'
call PrintRegisterAX
mov ax, 'ал'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'бл'
call PrintRegisterAX
mov ax, 'ок'
call PrintRegisterAX
mov ax, 'но'
call PrintRegisterAX
mov ax, 'т '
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
jmp ColorProgram

.keyx1:
mov cx, ControlProgram
mov [Program], cx
jmp [Program]
.keyx2:
mov cx, SystemProgram
mov [Program], cx
jmp [Program]
.keyx3:
mov cx, TerminalProgram
mov [Program], cx
jmp [Program]
.keyx4:
mov cx, NotepadProgram
mov [Program], cx
jmp [Program]