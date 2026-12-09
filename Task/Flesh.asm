FleshRead:
xor ax, ax
mov es, ax
mov bx, Flesh
mov ah, 02h
mov al, 1
mov ch, 0
mov cl, 2
mov dh, 0
mov dl, 80h
int 13h 
mov byte [Flesh + 42], 0
jc Switch
mov cl, [Flesh]
mov [PasswordVariable], cl
mov cl, [Flesh + 1]
mov [PasswordVariable + 1], cl
mov cl, [Flesh + 2]
mov [PasswordVariable + 2], cl
mov cl, [Flesh + 3]
mov [PasswordVariable + 3], cl
mov cl, [Flesh + 4]
mov [PasswordVariable + 4], cl

mov cl, [Flesh + 5]
mov [ColorSHOW], cl
mov cl, [Flesh + 6]
mov [ColorSHOW + 1], cl
mov cl, [Flesh + 7]
mov [ColorSHOW + 2], cl
mov cl, [Flesh + 8]
mov [ColorSHOW + 3], cl

mov cl, [Flesh + 9]
mov [User], cl
mov cl, [Flesh + 10]
mov [User + 1], cl
mov cl, [Flesh + 11]
mov [User + 2], cl
mov cl, [Flesh + 12]
mov [User + 3], cl
mov cl, [Flesh + 13]
mov [User + 4], cl
mov cl, [Flesh + 14]
mov [User + 5], cl
mov cl, [Flesh + 15]
mov [User + 6], cl
mov cl, [Flesh + 16]
mov [User + 7], cl
mov cl, [Flesh + 17]
mov [User + 8], cl
mov cl, [Flesh + 18]
mov [User + 9], cl

mov cl, [Flesh + 19]
mov [Note1], cl
mov cl, [Flesh + 20]
mov [Note1 + 1], cl
mov cl, [Flesh + 21]
mov [Note1 + 2], cl
mov cl, [Flesh + 22]
mov [Note1 + 3], cl
mov cl, [Flesh + 23]
mov [Note1 + 4], cl
mov cl, [Flesh + 24]
mov [Note1 + 5], cl
mov cl, [Flesh + 25]
mov [Note1 + 6], cl
mov cl, [Flesh + 26]
mov [Note1 + 7], cl
mov cl, [Flesh + 27]
mov [Note1 + 8], cl
mov cl, [Flesh + 28]
mov [Note1 + 9], cl
mov cl, [Flesh + 29]
mov [Note1 + 10], cl
mov cl, [Flesh + 30]
mov [Note1 + 11], cl
mov cl, [Flesh + 31]
mov [Note1 + 12], cl
mov cl, [Flesh + 32]
mov [Note1 + 13], cl
mov cl, [Flesh + 33]
mov [Note1 + 14], cl
mov cl, [Flesh + 34]
mov [Note1 + 15], cl
mov cl, [Flesh + 35]
mov [Note1 + 16], cl
mov cl, [Flesh + 36]
mov [Note1 + 17], cl
mov cl, [Flesh + 37]
mov [Note1 + 18], cl
mov cl, [Flesh + 38]
mov [Note1 + 19], cl
mov cl, [Flesh + 39]
mov [Note1 + 20], cl

mov cl, [Flesh + 40]
mov [MixCursor], cl
mov cl, [Flesh + 41]
mov [MixColor], cl

ret

FleshWrite:

mov cl, [PasswordVariable]
mov [Flesh], cl
mov cl, [PasswordVariable + 1]
mov [Flesh + 1], cl
mov cl, [PasswordVariable + 2]
mov [Flesh + 2], cl
mov cl, [PasswordVariable + 3]
mov [Flesh + 3], cl
mov cl, [PasswordVariable + 4]
mov [Flesh + 4], cl

mov cl, [ColorSHOW]
mov [Flesh + 5], cl
mov cl, [ColorSHOW + 1]
mov [Flesh + 6], cl
mov cl, [ColorSHOW + 2]
mov [Flesh + 7], cl
mov cl, [ColorSHOW + 3]
mov [Flesh + 8], cl

mov cl, [User]
mov [Flesh + 9], cl
mov cl, [User + 1]
mov [Flesh + 10], cl
mov cl, [User + 2]
mov [Flesh + 11], cl
mov cl, [User + 3]
mov [Flesh + 12], cl
mov cl, [User + 4]
mov [Flesh + 13], cl
mov cl, [User + 5]
mov [Flesh + 14], cl
mov cl, [User + 6]
mov [Flesh + 15], cl
mov cl, [User + 7]
mov [Flesh + 16], cl
mov cl, [User + 8]
mov [Flesh + 17], cl
mov cl, [User + 9]
mov [Flesh + 18], cl

mov cl, [Note1]
mov [Flesh + 19], cl
mov cl, [Note1 + 1]
mov [Flesh + 20], cl
mov cl, [Note1 + 2]
mov [Flesh + 21], cl
mov cl, [Note1 + 3]
mov [Flesh + 22], cl
mov cl, [Note1 + 4]
mov [Flesh + 23], cl
mov cl, [Note1 + 5]
mov [Flesh + 24], cl
mov cl, [Note1 + 6]
mov [Flesh + 25], cl
mov cl, [Note1 + 7]
mov [Flesh + 26], cl
mov cl, [Note1 + 8]
mov [Flesh + 27], cl
mov cl, [Note1 + 9]
mov [Flesh + 28], cl
mov cl, [Note1 + 10]
mov [Flesh + 29], cl
mov cl, [Note1 + 11]
mov [Flesh + 30], cl
mov cl, [Note1 + 12]
mov [Flesh + 31], cl
mov cl, [Note1 + 13]
mov [Flesh + 32], cl
mov cl, [Note1 + 14]
mov [Flesh + 33], cl
mov cl, [Note1 + 15]
mov [Flesh + 34], cl
mov cl, [Note1 + 16]
mov [Flesh  + 35], cl
mov cl, [Note1 + 17]
mov [Flesh  + 36], cl
mov cl, [Note1 + 18]
mov [Flesh + 37], cl
mov cl, [Note1 + 19]
mov [Flesh + 38], cl
mov cl, [Note1 + 20]
mov [Flesh + 39], cl
mov cl, [MixCursor]
mov [Flesh + 40], cl
mov cl, [MixColor]
mov [Flesh + 41], cl


xor ax, ax
mov es, ax
mov bx, Flesh
mov ah, 03h
mov al, 1
mov ch, 0
mov cl, 2
mov dh, 0
mov dl, 80h
int 13h
jc Switch
call FleshRead
ret


