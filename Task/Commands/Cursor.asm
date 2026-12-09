Cursor:
; проверка курсор корня Cursor
mov cl, [Text + 8]
cmp cl, 'D'
jne .NotCursorDel
mov cl, [Text + 9]
cmp cl, 'e'
jne .NotCursorDel
mov cl, [Text + 10]
cmp cl, 'l'
jne .NotCursorDel
mov cl, [Text + 11]
cmp cl, ' '
jne .NotCursorDel
mov cl, [Text + 12]
cmp cl, ' '
jne .NotCursorDel
mov cl, [Text + 13]
cmp cl, ' '
jne .NotCursorDel
mov cl, [Text + 14]
cmp cl, ' '
jne .NotCursorDel
mov cl, [Text + 15]
cmp cl, ' '
jne .NotCursorDel
mov cl, [Text + 16]
cmp cl, ' '
jne .NotCursorDel
mov cl, [Text + 17]
cmp cl, ' '
jne .NotCursorDel
mov cl, [Text + 18]
cmp cl, ' '
jne .NotCursorDel
mov cl, [Text + 19]
cmp cl, ' '
jne .NotCursorDel
mov cl, [Text + 20]
cmp cl, ' '
jne .NotCursorDel
call CursorDel
.NotCursorDel:
mov cl, [Text + 8]
cmp cl, 'M'
jne .NotCursorMini
mov cl, [Text + 9]
cmp cl, 'i'
jne .NotCursorMini
mov cl, [Text + 10]
cmp cl, 'n'
jne .NotCursorMini
mov cl, [Text + 11]
cmp cl, 'i'
jne .NotCursorMini
mov cl, [Text + 12]
cmp cl, ' '
jne .NotCursorMini
mov cl, [Text + 13]
cmp cl, ' '
jne .NotCursorMini
mov cl, [Text + 14]
cmp cl, ' '
jne .NotCursorMini
mov cl, [Text + 15]
cmp cl, ' '
jne .NotCursorMini
mov cl, [Text + 16]
cmp cl, ' '
jne .NotCursorMini
mov cl, [Text + 17]
cmp cl, ' '
jne .NotCursorMini
mov cl, [Text + 18]
cmp cl, ' '
jne .NotCursorMini
mov cl, [Text + 19]
cmp cl, ' '
jne .NotCursorMini
mov cl, [Text + 20]
cmp cl, ' '
jne .NotCursorMini
call CursorMini
.NotCursorMini:
mov cl, [Text + 8]
cmp cl, 'B'
jne .NotCursorBig
mov cl, [Text + 9]
cmp cl, 'i'
jne .NotCursorBig
mov cl, [Text + 10]
cmp cl, 'g'
jne .NotCursorBig
mov cl, [Text + 11]
cmp cl, ' '
jne .NotCursorBig
mov cl, [Text + 12]
cmp cl, ' '
jne .NotCursorBig
mov cl, [Text + 13]
cmp cl, ' '
jne .NotCursorBig
mov cl, [Text + 14]
cmp cl, ' '
jne .NotCursorBig
mov cl, [Text + 15]
cmp cl, ' '
jne .NotCursorBig
mov cl, [Text + 16]
cmp cl, ' '
jne .NotCursorBig
mov cl, [Text + 17]
cmp cl, ' '
jne .NotCursorBig
mov cl, [Text + 18]
cmp cl, ' '
jne .NotCursorBig
mov cl, [Text + 19]
cmp cl, ' '
jne .NotCursorBig
mov cl, [Text + 20]
cmp cl, ' '
jne .NotCursorBig
call CursorBig
.NotCursorBig:
mov cl, [Text + 8]
cmp cl, 'T'
jne .NotCursorText
mov cl, [Text + 9]
cmp cl, 'e'
jne .NotCursorText
mov cl, [Text + 10]
cmp cl, 'x'
jne .NotCursorText
mov cl, [Text + 11]
cmp cl, 't'
jne .NotCursorText
mov cl, [Text + 12]
cmp cl, ' '
jne .NotCursorText
mov cl, [Text + 13]
cmp cl, ' '
jne .NotCursorText
mov cl, [Text + 14]
cmp cl, ' '
jne .NotCursorText
mov cl, [Text + 15]
cmp cl, ' '
jne .NotCursorText
mov cl, [Text + 16]
cmp cl, ' '
jne .NotCursorText
mov cl, [Text + 17]
cmp cl, ' '
jne .NotCursorText
mov cl, [Text + 18]
cmp cl, ' '
jne .NotCursorText
mov cl, [Text + 19]
cmp cl, ' '
jne .NotCursorText
mov cl, [Text + 20]
cmp cl, ' '
jne .NotCursorText
call CursorText
.NotCursorText:
call ClearVariableInput
ret