TerminalProgram:
call Start2State
mov cl, "T"
mov [ProgramText + 1], cl
mov cl, "e"
mov [ProgramText + 2], cl
mov cl, "r"
mov [ProgramText + 3], cl
mov cl, "m"
mov [ProgramText + 4], cl
mov cl, "i"
mov [ProgramText + 5], cl
mov cl, "n"
mov [ProgramText + 6], cl
mov cl, "a"
mov [ProgramText + 7], cl
mov cl, "l"
mov [ProgramText + 8], cl
mov cl, 0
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
mov ax, 'те'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'рм'
call PrintRegisterAX
mov ax, 'ин'
call PrintRegisterAX
mov ax, 'ал'
call PrintRegisterAX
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
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov cl, '|'
mov bl, [ColorSHOW]
call PrintRegisterCL
.LoopInput:
call Input
call PrintVariableInput
call Perfix
call ClearVariableInput
jmp .Loop
