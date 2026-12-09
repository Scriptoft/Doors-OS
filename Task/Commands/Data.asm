Data:
; проверка курсор корня Color
mov cl, [Text + 6]
cmp cl, 'U'
jne .NotUser
mov cl, [Text + 7]
cmp cl, 's'
jne .NotUser
mov cl, [Text + 8]
cmp cl, 'e'
jne .NotUser
mov cl, [Text + 9]
cmp cl, 'r'
jne .NotUser
mov cl, [Text + 10]
cmp cl, '='
jne .NotUser
mov cl, [Text + 11]
mov [User], cl
mov cl, [Text + 12]
mov [User + 1], cl
mov cl, [Text + 13]
mov [User + 2], cl
mov cl, [Text + 14]
mov [User + 3], cl
mov cl, [Text + 15]
mov [User + 4], cl
mov cl, [Text + 16]
mov [User + 5], cl
mov cl, [Text + 17]
mov [User + 6], cl
mov cl, [Text + 18]
mov [User + 7], cl
mov cl, [Text + 19]
mov [User + 8], cl
mov cl, [Text + 20]
mov [User + 9], cl
jmp .ExitSet
.NotUser:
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
mov [ColorSHOW], cl
mov cl, [Text + 13]
mov [ColorSHOW + 1], cl
mov cl, [Text + 14]
mov [ColorSHOW + 2], cl
mov cl, [Text + 15]
mov [ColorSHOW + 3], cl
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
jmp .ExitSet
.NotColor:
; проверка курсор корня Color
mov cl, [Text + 6]
cmp cl, 'P'
jne .NotPassword
mov cl, [Text + 7]
cmp cl, 'a'
jne .NotPassword
mov cl, [Text + 8]
cmp cl, 's'
jne .NotPassword
mov cl, [Text + 9]
cmp cl, 's'
jne .NotPassword
mov cl, [Text + 10]
cmp cl, '='
jne .NotPassword
mov cl, [Text + 11]
mov [PasswordVariable], cl
mov cl, [Text + 12]
mov [PasswordVariable + 1], cl
mov cl, [Text + 13]
mov [PasswordVariable + 2], cl
mov cl, [Text + 14]
mov [PasswordVariable + 3], cl
mov cl, [Text + 15]
mov [PasswordVariable + 4], cl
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
jmp .ExitSet
.NotPassword:
.ExitSet:
call ClearVariableInput
ret



