Set:
; проверка курсор корня Color
mov cl, [Text + 5]
cmp cl, 'S'
jne .NotTerminal
mov cl, [Text + 6]
cmp cl, 'h'
jne .NotTerminal
mov cl, [Text + 7]
cmp cl, 'e'
jne .NotTerminal
mov cl, [Text + 8]
cmp cl, 'l'
jne .NotTerminal
mov cl, [Text + 9]
cmp cl, '='
jne .NotTerminal
mov cl, [Text + 10]
cmp cl, 'T'
jne .NotTerminal
mov cl, [Text + 11]
cmp cl, 'e'
jne .NotTerminal
mov cl, [Text + 12]
cmp cl, 'r'
jne .NotTerminal
mov cl, [Text + 13]
cmp cl, 'm'
jne .NotTerminal
mov cl, [Text + 14]
cmp cl, 'i'
jne .NotTerminal
mov cl, [Text + 15]
cmp cl, 'n'
jne .NotTerminal
mov cl, [Text + 16]
cmp cl, 'a'
jne .NotTerminal
mov cl, [Text + 17]
cmp cl, 'l'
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
mov cx, TerminalProgram
mov [Shel], cx
.NotTerminal:
mov cl, [Text + 5]
cmp cl, 'S'
jne .NotDesktop
mov cl, [Text + 6]
cmp cl, 'h'
jne .NotDesktop
mov cl, [Text + 7]
cmp cl, 'e'
jne .NotDesktop
mov cl, [Text + 8]
cmp cl, 'l'
jne .NotDesktop
mov cl, [Text + 9]
cmp cl, '='
jne .NotDesktop
mov cl, [Text + 10]
cmp cl, 'D'
jne .NotDesktop
mov cl, [Text + 11]
cmp cl, 'e'
jne .NotDesktop
mov cl, [Text + 12]
cmp cl, 's'
jne .NotDesktop
mov cl, [Text + 13]
cmp cl, 'k'
jne .NotDesktop
mov cl, [Text + 14]
cmp cl, 't'
jne .NotDesktop
mov cl, [Text + 15]
cmp cl, 'o'
jne .NotDesktop
mov cl, [Text + 16]
cmp cl, 'p'
jne .NotDesktop
mov cl, [Text + 17]
cmp cl, ' '
jne .NotDesktop
mov cl, [Text + 18]
cmp cl, ' '
jne .NotDesktop
mov cl, [Text + 19]
cmp cl, ' '
jne .NotDesktop
mov cl, [Text + 20]
cmp cl, ' '
jne .NotDesktop
mov cx, Desktop
mov [Shel], cx
.NotDesktop:
.ExitSet:
call ClearVariableInput
ret