Desktop:
call Start0State
mov cl, "D"
mov [ShelText + 1], cl
mov cl, "e"
mov [ShelText + 2], cl
mov cl, "s"
mov [ShelText + 3], cl
mov cl, "k"
mov [ShelText + 4], cl
mov cl, "t"
mov [ShelText + 5], cl
mov cl, "o"
mov [ShelText + 6], cl
mov cl, "p"
mov [ShelText + 7], cl
mov cl, 0
mov [ShelText + 8], cl
mov [ShelText + 9], cl
mov [ShelText + 10], cl
mov [ShelText + 11], cl
mov [ShelText + 12], cl
mov [ShelText + 13], cl
mov [ShelText + 14], cl
mov [ShelText + 15], cl
mov [ShelText + 16], cl
mov [ShelText + 17], cl
mov [ShelText + 18], cl
mov [ShelText + 19], cl
mov [ShelText + 20], cl
call Addresator
mov cl, 0
mov [SectionText + 1], cl
mov [SectionText + 2], cl
mov [SectionText + 3], cl
mov [SectionText + 4], cl
mov [SectionText + 5], cl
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
mov ax, 'ра'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'бо'
call PrintRegisterAX
mov ax, 'чи'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX
mov ax, 'ст'
call PrintRegisterAX
mov ax, 'ол'
call PrintRegisterAX
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov ax, 'ка'
call PrintRegisterAX
mov bl, [ColorSHOW]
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
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'ин'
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
cmp si, 2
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
jmp ColorProgram

.keyx1:
mov cx, CustomizationSection
mov [SectionVariable], cx
jmp [SectionVariable]
.keyx2:
mov cx, ToolsSection
mov [SectionVariable], cx
jmp [SectionVariable]