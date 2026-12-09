NotepadProgram:
call Start2State
mov cl, "N"
mov [ProgramText + 1], cl
mov cl, "o"
mov [ProgramText + 2], cl
mov cl, "t"
mov [ProgramText + 3], cl
mov cl, "e"
mov [ProgramText + 4], cl
mov cl, "P"
mov [ProgramText + 5], cl
mov cl, "a"
mov [ProgramText + 6], cl
mov cl, "d"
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
mov ax, 'бл'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'ок'
call PrintRegisterAX
mov ax, 'но'
call PrintRegisterAX
mov ax, 'т '
call PrintRegisterAX
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov cl, '|'
mov bl, [ColorSHOW]
call PrintRegisterCL
.LoopInput:
.input:
mov dh, 22
mov dl, 2
call SetCursorCoordinates
mov ax, 'вв'
call PrintRegisterAX
mov ax, 'ед'
call PrintRegisterAX
mov ax, 'ит'
call PrintRegisterAX
mov ax, 'е '
call PrintRegisterAX
mov ax, 'лю'
call PrintRegisterAX
mov ax, 'бо'
call PrintRegisterAX
mov ax, 'й '
call PrintRegisterAX
mov ax, 'те'
call PrintRegisterAX
mov ax, 'кс'
call PrintRegisterAX
mov ax, 'т.'
call PrintRegisterAX
mov dh, 4
mov dl, 2
call SetCursorCoordinates
mov ax, 'со'
call PrintRegisterAX
mov ax, 'хр'
call PrintRegisterAX
mov ax, 'ан'
call PrintRegisterAX
mov ax, 'ен'
call PrintRegisterAX
mov ax, 'о:'
call PrintRegisterAX
call CursorRightOne
call .Print1
call ClearVariableInput
call Input
call .Keyx1
jmp .Loop


.Print1:
mov cl, [Note1 + 1]
call PrintRegisterCL
mov cl, [Note1 + 2]
call PrintRegisterCL
mov cl, [Note1 + 3]
call PrintRegisterCL
mov cl, [Note1 + 4]
call PrintRegisterCL
mov cl, [Note1 + 5]
call PrintRegisterCL
mov cl, [Note1 + 6]
call PrintRegisterCL
mov cl, [Note1 + 7]
call PrintRegisterCL
mov cl, [Note1 + 8]
call PrintRegisterCL
mov cl, [Note1 + 9]
call PrintRegisterCL
mov cl, [Note1 + 10]
call PrintRegisterCL
mov cl, [Note1 + 11]
call PrintRegisterCL
mov cl, [Note1 + 12]
call PrintRegisterCL
mov cl, [Note1 + 13]
call PrintRegisterCL
mov cl, [Note1 + 14]
call PrintRegisterCL
mov cl, [Note1 + 15]
call PrintRegisterCL
mov cl, [Note1 + 16]
call PrintRegisterCL
mov cl, [Note1 + 17]
call PrintRegisterCL
mov cl, [Note1 + 18]
call PrintRegisterCL
mov cl, [Note1 + 19]
call PrintRegisterCL
mov cl, [Note1 + 20]
call PrintRegisterCL
mov cl, [Note1 + 21]
call PrintRegisterCL
ret
.Keyx1:
mov cl, [Text]
mov [Note1], cl
mov cl, [Text + 1]
mov [Note1 + 1], cl
mov cl, [Text + 2]
mov [Note1 + 2], cl
mov cl, [Text + 3]
mov [Note1 + 3], cl
mov cl, [Text + 4]
mov [Note1 + 4], cl
mov cl, [Text + 5]
mov [Note1 + 5], cl
mov cl, [Text + 6]
mov [Note1 + 6], cl
mov cl, [Text + 7]
mov [Note1 + 7], cl
mov cl, [Text + 8]
mov [Note1 + 8], cl
mov cl, [Text + 9]
mov [Note1 + 9], cl
mov cl, [Text + 10]
mov [Note1 + 10], cl
mov cl, [Text + 11]
mov [Note1 + 11], cl
mov cl, [Text + 12]
mov [Note1 + 12], cl
mov cl, [Text + 13]
mov [Note1 + 13], cl
mov cl, [Text + 14]
mov [Note1 + 14], cl
mov cl, [Text + 15]
mov [Note1 + 15], cl
mov cl, [Text + 16]
mov [Note1 + 16], cl
mov cl, [Text + 17]
mov [Note1 + 17], cl
mov cl, [Text + 18]
mov [Note1 + 18], cl
mov cl, [Text + 19]
mov [Note1 + 19], cl
mov cl, [Text + 20]
mov [Note1 + 20], cl
mov cl, [Text + 21]
mov [Note1 + 21], cl
ret
