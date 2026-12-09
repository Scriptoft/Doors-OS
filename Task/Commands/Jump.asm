Jump:
; проверка курсор корня Color
mov cl, [Text + 6]
cmp cl, 'C'
jne .NotColor
mov cl, [Text + 7]
cmp cl, 'o'
jne .NotColor
mov cl, [Text + 8]
cmp cl, 'l'
jne .NotColor
mov cl, [Text + 9]
cmp cl, 'o'
jne .NotColor
mov cl, [Text + 10]
cmp cl, 'r'
jne .NotColor
mov cl, [Text + 11]
cmp cl, ' '
jne .NotColor
mov cl, [Text + 12]
cmp cl, ' '
jne .NotColor
mov cl, [Text + 13]
cmp cl, ' '
jne .NotColor
mov cl, [Text + 14]
cmp cl, ' '
jne .NotColor
mov cl, [Text + 15]
cmp cl, ' '
jne .NotColor
mov cl, [Text + 16]
cmp cl, ' '
jne .NotColor
mov cl, [Text + 17]
cmp cl, ' '
jne .NotColor
mov cl, [Text + 18]
cmp cl, ' '
jne .NotColor
mov cl, [Text + 19]
cmp cl, ' '
jne .NotColor
mov cl, [Text + 20]
cmp cl, ' '
jne .NotColor
Jmp ColorProgram
.NotColor:
; проверка курсор корня Control
mov cl, [Text + 6]
cmp cl, 'C'
jne .NotControl
mov cl, [Text + 7]
cmp cl, 'o'
jne .NotControl
mov cl, [Text + 8]
cmp cl, 'n'
jne .NotControl
mov cl, [Text + 9]
cmp cl, 't'
jne .NotControl
mov cl, [Text + 10]
cmp cl, 'r'
jne .NotControl
mov cl, [Text + 11]
cmp cl, 'o'
jne .NotControl
mov cl, [Text + 12]
cmp cl, 'l'
jne .NotControl
mov cl, [Text + 13]
cmp cl, ' '
jne .NotControl
mov cl, [Text + 14]
cmp cl, ' '
jne .NotControl
mov cl, [Text + 15]
cmp cl, ' '
jne .NotControl
mov cl, [Text + 16]
cmp cl, ' '
jne .NotControl
mov cl, [Text + 17]
cmp cl, ' '
jne .NotControl
mov cl, [Text + 18]
cmp cl, ' '
jne .NotControl
mov cl, [Text + 19]
cmp cl, ' '
jne .NotControl
mov cl, [Text + 20]
cmp cl, ' '
jne .NotControl
Jmp ControlProgram
.NotControl:
; проверка курсор корня CustomCursor
mov cl, [Text + 6]
cmp cl, 'C'
jne .NotCustomCursor
mov cl, [Text + 7]
cmp cl, 'u'
jne .NotCustomCursor
mov cl, [Text + 8]
cmp cl, 's'
jne .NotCustomCursor
mov cl, [Text + 9]
cmp cl, 't'
jne .NotCustomCursor
mov cl, [Text + 10]
cmp cl, 'o'
jne .NotCustomCursor
mov cl, [Text + 11]
cmp cl, 'm'
jne .NotCustomCursor
mov cl, [Text + 12]
cmp cl, 'C'
jne .NotCustomCursor
mov cl, [Text + 13]
cmp cl, 'u'
jne .NotCustomCursor
mov cl, [Text + 14]
cmp cl, 'r'
jne .NotCustomCursor
mov cl, [Text + 15]
cmp cl, 's'
jne .NotCustomCursor
mov cl, [Text + 16]
cmp cl, 'o'
jne .NotCustomCursor
mov cl, [Text + 17]
cmp cl, 'r'
jne .NotCustomCursor
mov cl, [Text + 18]
cmp cl, ' '
jne .NotCustomCursor
mov cl, [Text + 19]
cmp cl, ' '
jne .NotCustomCursor
mov cl, [Text + 20]
cmp cl, ' '
jne .NotCustomCursor
Jmp CustomCursorProgram
.NotCustomCursor:
; проверка курсор корня System
mov cl, [Text + 6]
cmp cl, 'S'
jne .NotSystem
mov cl, [Text + 7]
cmp cl, 'y'
jne .NotSystem
mov cl, [Text + 8]
cmp cl, 's'
jne .NotSystem
mov cl, [Text + 9]
cmp cl, 't'
jne .NotSystem
mov cl, [Text + 10]
cmp cl, 'e'
jne .NotSystem
mov cl, [Text + 11]
cmp cl, 'm'
jne .NotSystem
mov cl, [Text + 12]
cmp cl, ' '
jne .NotSystem
mov cl, [Text + 13]
cmp cl, ' '
jne .NotSystem
mov cl, [Text + 14]
cmp cl, ' '
jne .NotSystem
mov cl, [Text + 15]
cmp cl, ' '
jne .NotSystem
mov cl, [Text + 16]
cmp cl, ' '
jne .NotSystem
mov cl, [Text + 17]
cmp cl, ' '
jne .NotSystem
mov cl, [Text + 18]
cmp cl, ' '
jne .NotSystem
mov cl, [Text + 19]
cmp cl, ' '
jne .NotSystem
mov cl, [Text + 20]
cmp cl, ' '
jne .NotSystem
Jmp SystemProgram
.NotSystem:
; проверка курсор корня Terminal
mov cl, [Text + 6]
cmp cl, 'T'
jne .NotTerminal
mov cl, [Text + 7]
cmp cl, 'e'
jne .NotTerminal
mov cl, [Text + 8]
cmp cl, 'r'
jne .NotTerminal
mov cl, [Text + 9]
cmp cl, 'm'
jne .NotTerminal
mov cl, [Text + 10]
cmp cl, 'i'
jne .NotTerminal
mov cl, [Text + 11]
cmp cl, 'n'
jne .NotTerminal
mov cl, [Text + 12]
cmp cl, 'a'
jne .NotTerminal
mov cl, [Text + 13]
cmp cl, 'l'
jne .NotTerminal
mov cl, [Text + 14]
cmp cl, ' '
jne .NotTerminal
mov cl, [Text + 15]
cmp cl, ' '
jne .NotTerminal
mov cl, [Text + 16]
cmp cl, ' '
jne .NotTerminal
mov cl, [Text + 17]
cmp cl, ' '
jne .NotTerminal
mov cl, [Text + 18]
cmp cl, ' '
jne .NotTerminal
mov cl, [Text + 19]
cmp cl, ' '
jne .NotTerminal
mov cl, [Text + 20]
cmp cl, ' '
jne .NotTerminal
Jmp TerminalProgram
.NotTerminal:
call ClearVariableInput
ret