Perfix:
; проверка перфикса Jump
mov cl, [Text + 1]
cmp cl, 'J'
jne .NotJump
mov cl, [Text + 2]
cmp cl, 'u'
jne .NotJump
mov cl, [Text + 3]
cmp cl, 'm'
jne .NotJump
mov cl, [Text + 4]
cmp cl, 'p'
jne .NotJump
mov cl, [Text + 5]
cmp cl, ' '
jne .NotJump
call Jump
jmp .ExitPerfix
.NotJump:
; проверка перфикса Control
mov cl, [Text + 1]
cmp cl, 'C'
jne .NotControl
mov cl, [Text + 2]
cmp cl, 'o'
jne .NotControl
mov cl, [Text + 3]
cmp cl, 'n'
jne .NotControl
mov cl, [Text + 4]
cmp cl, 't'
jne .NotControl
mov cl, [Text + 5]
cmp cl, 'r'
jne .NotControl
mov cl, [Text + 6]
cmp cl, 'o'
jne .NotControl
mov cl, [Text + 7]
cmp cl, 'l'
jne .NotControl
mov cl, [Text + 8]
cmp cl, ' '
jne .NotControl
call Control
jmp .ExitPerfix
.NotControl:
; проверка перфикса Color
mov cl, [Text + 1]
cmp cl, 'C'
jne .NotColor
mov cl, [Text + 2]
cmp cl, 'o'
jne .NotColor
mov cl, [Text + 3]
cmp cl, 'l'
jne .NotColor
mov cl, [Text + 4]
cmp cl, 'o'
jne .NotColor
mov cl, [Text + 5]
cmp cl, 'r'
jne .NotColor
mov cl, [Text + 6]
cmp cl, ' '
jne .NotColor
call Color
jmp .ExitPerfix
.NotColor:
; проверка перфикса Set
mov cl, [Text + 1]
cmp cl, 'S'
jne .NotSet
mov cl, [Text + 2]
cmp cl, 'e'
jne .NotSet
mov cl, [Text + 3]
cmp cl, 't'
jne .NotSet
mov cl, [Text + 4]
cmp cl, ' '
jne .NotSet
call Set
jmp .ExitPerfix
.NotSet:
; проверка перфикса Set
mov cl, [Text + 1]
cmp cl, 'C'
jne .NotCursor
mov cl, [Text + 2]
cmp cl, 'u'
jne .NotCursor
mov cl, [Text + 3]
cmp cl, 'r'
jne .NotCursor
mov cl, [Text + 4]
cmp cl, 's'
jne .NotCursor
mov cl, [Text + 5]
cmp cl, 'o'
jne .NotCursor
mov cl, [Text + 6]
cmp cl, 'r'
jne .NotCursor
mov cl, [Text + 7]
cmp cl, ' '
jne .NotCursor
call Cursor
jmp .ExitPerfix
.NotCursor:
; проверка перфикса Set
mov cl, [Text + 1]
cmp cl, 'D'
jne .NotData
mov cl, [Text + 2]
cmp cl, 'a'
jne .NotData
mov cl, [Text + 3]
cmp cl, 't'
jne .NotData
mov cl, [Text + 4]
cmp cl, 'a'
jne .NotData
mov cl, [Text + 5]
cmp cl, ' '
jne .NotData
call Data
jmp .ExitPerfix
.NotData:
; проверка перфикса Set
mov cl, [Text + 1]
cmp cl, 'S'
jne .NotScreen
mov cl, [Text + 2]
cmp cl, 'c'
jne .NotScreen
mov cl, [Text + 3]
cmp cl, 'r'
jne .NotScreen
mov cl, [Text + 4]
cmp cl, 'e'
jne .NotScreen
mov cl, [Text + 5]
cmp cl, 'e'
jne .NotScreen
mov cl, [Text + 6]
cmp cl, 'n'
jne .NotScreen
mov cl, [Text + 7]
cmp cl, ' '
jne .NotScreen
call Screen
jmp .ExitPerfix
.NotScreen:
.ExitPerfix:
call ClearVariableInput
ret