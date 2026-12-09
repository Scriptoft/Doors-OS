Screen:
; проверка экран корня Screen
mov cl, [Text + 8]
cmp cl, 'L'
jne .NotScreenLight
mov cl, [Text + 9]
cmp cl, 'i'
jne .NotScreenLight
mov cl, [Text + 10]
cmp cl, 'g'
jne .NotScreenLight
mov cl, [Text + 11]
cmp cl, 'h'
jne .NotScreenLight
mov cl, [Text + 12]
cmp cl, 't'
jne .NotScreenLight
mov cl, [Text + 13]
cmp cl, ' '
jne .NotScreenLight
mov cl, [Text + 14]
cmp cl, ' '
jne .NotScreenLight
mov cl, [Text + 15]
cmp cl, ' '
jne .NotScreenLight
mov cl, [Text + 16]
cmp cl, ' '
jne .NotScreenLight
mov cl, [Text + 17]
cmp cl, ' '
jne .NotScreenLight
mov cl, [Text + 18]
cmp cl, ' '
jne .NotScreenLight
mov cl, [Text + 19]
cmp cl, ' '
jne .NotScreenLight
mov cl, [Text + 20]
cmp cl, ' '
jne .NotScreenLight
call LightColor
.NotScreenLight:
mov cl, [Text + 8]
cmp cl, 'N'
jne .NotScreenNormal
mov cl, [Text + 9]
cmp cl, 'o'
jne .NotScreenNormal
mov cl, [Text + 10]
cmp cl, 'r'
jne .NotScreenNormal
mov cl, [Text + 11]
cmp cl, 'm'
jne .NotScreenNormal
mov cl, [Text + 12]
cmp cl, 'a'
jne .NotScreenNormal
mov cl, [Text + 13]
cmp cl, 'l'
jne .NotScreenNormal
mov cl, [Text + 14]
cmp cl, ' '
jne .NotScreenNormal
mov cl, [Text + 15]
cmp cl, ' '
jne .NotScreenNormal
mov cl, [Text + 16]
cmp cl, ' '
jne .NotScreenNormal
mov cl, [Text + 17]
cmp cl, ' '
jne .NotScreenNormal
mov cl, [Text + 18]
cmp cl, ' '
jne .NotScreenNormal
mov cl, [Text + 19]
cmp cl, ' '
jne .NotScreenNormal
mov cl, [Text + 20]
cmp cl, ' '
jne .NotScreenNormal
call NormalColor
.NotScreenNormal:
mov cl, [Text + 8]
cmp cl, 'D'
jne .NotScreenDark
mov cl, [Text + 9]
cmp cl, 'a'
jne .NotScreenDark
mov cl, [Text + 10]
cmp cl, 'r'
jne .NotScreenDark
mov cl, [Text + 11]
cmp cl, 'k'
jne .NotScreenDark
mov cl, [Text + 12]
cmp cl, ' '
jne .NotScreenDark
mov cl, [Text + 13]
cmp cl, ' '
jne .NotScreenDark
mov cl, [Text + 14]
cmp cl, ' '
jne .NotScreenDark
mov cl, [Text + 15]
cmp cl, ' '
jne .NotScreenDark
mov cl, [Text + 16]
cmp cl, ' '
jne .NotScreenDark
mov cl, [Text + 17]
cmp cl, ' '
jne .NotScreenDark
mov cl, [Text + 18]
cmp cl, ' '
jne .NotScreenDark
mov cl, [Text + 19]
cmp cl, ' '
jne .NotScreenDark
mov cl, [Text + 20]
cmp cl, ' '
jne .NotScreenDark
call DarkColor
.NotScreenDark:
call ClearVariableInput
ret
