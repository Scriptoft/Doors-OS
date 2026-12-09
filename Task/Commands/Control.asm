Control:
; проверка курсор корня Switch
mov cl, [Text + 9]
cmp cl, 'S'
jne .NotSwitch
mov cl, [Text + 10]
cmp cl, 'w'
jne .NotSwitch
mov cl, [Text + 11]
cmp cl, 'i'
jne .NotSwitch
mov cl, [Text + 12]
cmp cl, 't'
jne .NotSwitch
mov cl, [Text + 13]
cmp cl, 'c'
jne .NotSwitch
mov cl, [Text + 14]
cmp cl, 'h'
jne .NotSwitch
mov cl, [Text + 15]
cmp cl, ' '
jne .NotSwitch
mov cl, [Text + 16]
cmp cl, ' '
jne .NotSwitch
mov cl, [Text + 17]
cmp cl, ' '
jne .NotSwitch
mov cl, [Text + 18]
cmp cl, ' '
jne .NotSwitch
mov cl, [Text + 19]
cmp cl, ' '
jne .NotSwitch
mov cl, [Text + 20]
cmp cl, ' '
jne .NotSwitch
Jmp Switch
.NotSwitch:
; проверка курсор корня Sleep
mov cl, [Text + 9]
cmp cl, 'S'
jne .NotSleep
mov cl, [Text + 10]
cmp cl, 'l'
jne .NotSleep
mov cl, [Text + 11]
cmp cl, 'e'
jne .NotSleep
mov cl, [Text + 12]
cmp cl, 'e'
jne .NotSleep
mov cl, [Text + 13]
cmp cl, 'p'
jne .NotSleep
mov cl, [Text + 14]
cmp cl, ' '
jne .NotSleep
mov cl, [Text + 15]
cmp cl, ' '
jne .NotSleep
mov cl, [Text + 16]
cmp cl, ' '
jne .NotSleep
mov cl, [Text + 17]
cmp cl, ' '
jne .NotSleep
mov cl, [Text + 18]
cmp cl, ' '
jne .NotSleep
mov cl, [Text + 19]
cmp cl, ' '
jne .NotSleep
mov cl, [Text + 20]
cmp cl, ' '
jne .NotSleep
Jmp Sleep
.NotSleep:
; проверка курсор корня Restart
mov cl, [Text + 9]
cmp cl, 'R'
jne .NotRestart
mov cl, [Text + 10]
cmp cl, 'e'
jne .NotRestart
mov cl, [Text + 11]
cmp cl, 's'
jne .NotRestart
mov cl, [Text + 12]
cmp cl, 't'
jne .NotRestart
mov cl, [Text + 13]
cmp cl, 'a'
jne .NotRestart
mov cl, [Text + 14]
cmp cl, 'r'
jne .NotRestart
mov cl, [Text + 15]
cmp cl, 't'
jne .NotRestart
mov cl, [Text + 16]
cmp cl, ' '
jne .NotRestart
mov cl, [Text + 17]
cmp cl, ' '
jne .NotRestart
mov cl, [Text + 18]
cmp cl, ' '
jne .NotRestart
mov cl, [Text + 19]
cmp cl, ' '
jne .NotRestart
mov cl, [Text + 20]
cmp cl, ' '
jne .NotRestart
Jmp Restart
.NotRestart:
; проверка курсор корня Restart
mov cl, [Text + 9]
cmp cl, 'P'
jne .NotPassword
mov cl, [Text + 10]
cmp cl, 'a'
jne .NotPassword
mov cl, [Text + 11]
cmp cl, 's'
jne .NotPassword
mov cl, [Text + 12]
cmp cl, 's'
jne .NotPassword
mov cl, [Text + 13]
cmp cl, ' '
jne .NotPassword
mov cl, [Text + 14]
cmp cl, ' '
jne .NotPassword
mov cl, [Text + 15]
cmp cl, ' '
jne .NotPassword
mov cl, [Text + 16]
cmp cl, ' '
jne .NotPassword
mov cl, [Text + 17]
cmp cl, ' '
jne .NotPassword
mov cl, [Text + 18]
cmp cl, ' '
jne .NotPassword
mov cl, [Text + 19]
cmp cl, ' '
jne .NotPassword
mov cl, [Text + 20]
cmp cl, ' '
jne .NotPassword
mov cx, Password
mov [Program], cx
mov cx, Password
mov [Shel], cx
jmp [Program]
.NotPassword:
call ClearVariableInput
ret