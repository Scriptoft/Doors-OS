Input:
.loop1:
mov dh, 2
mov dl, 3
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd1
mov [Text + 1], al
mov si, Text + 1
call PrintVariable
jmp .loop2
.keyd1:
mov cl, " "
mov [Text + 1], cl
mov si, Text + 1
call PrintVariable
jmp .loop1
.loop2:
mov dh, 2
mov dl, 4
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd2
mov [Text + 2], al
mov si, Text + 2
call PrintVariable
jmp .loop3
.keyd2:
mov cl, " "
mov [Text + 2], cl
mov si, Text + 2
call PrintVariable
jmp .loop1
.loop3:
mov dh, 2
mov dl, 5
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd3
mov [Text + 3], al
mov si, Text + 3
call PrintVariable
jmp .loop4
.keyd3:
mov cl, " "
mov [Text + 3], cl
mov si, Text + 3
call PrintVariable
jmp .loop2
.loop4:
mov dh, 2
mov dl, 6
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd4
mov [Text + 4], al
mov si, Text + 4
call PrintVariable
jmp .loop5
.keyd4:
mov cl, " "
mov [Text + 4], cl
mov si, Text + 4
call PrintVariable
jmp .loop3
.loop5:
mov dh, 2
mov dl, 7
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd5
mov [Text + 5], al
mov si, Text + 5
call PrintVariable
jmp .loop6
.keyd5:
mov cl, " "
mov [Text + 5], cl
mov si, Text + 5
call PrintVariable
jmp .loop4
.loop6:
mov dh, 2
mov dl, 8
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd6
mov [Text + 6], al
mov si, Text + 6
call PrintVariable
jmp .loop7
.keyd6:
mov cl, " "
mov [Text + 6], cl
mov si, Text + 6
call PrintVariable
jmp .loop5
.loop7:
mov dh, 2
mov dl, 9
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd7
mov [Text + 7], al
mov si, Text + 7
call PrintVariable
jmp .loop8
.keyd7:
mov cl, " "
mov [Text + 7], cl
mov si, Text + 7
call PrintVariable
jmp .loop6
.loop8:
mov dh, 2
mov dl, 10
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd8
mov [Text + 8], al
mov si, Text + 8
call PrintVariable
jmp .loop9
.keyd8:
mov cl, " "
mov [Text + 8], cl
mov si, Text + 8
call PrintVariable
jmp .loop7
.loop9:
mov dh, 2
mov dl, 11
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd9
mov [Text + 9], al
mov si, Text + 9
call PrintVariable
jmp .loop10
.keyd9:
mov cl, " "
mov [Text + 9], cl
mov si, Text + 9
call PrintVariable
jmp .loop8
.loop10:
mov dh, 2
mov dl, 12
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd10
mov [Text + 10], al
mov si, Text + 10
call PrintVariable
jmp .loop11
.keyd10:
mov cl, " "
mov [Text + 10], cl
mov si, Text + 10
call PrintVariable
jmp .loop9
.loop11:
mov dh, 2
mov dl, 13
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd11
mov [Text + 11], al
mov si, Text + 11
call PrintVariable
jmp .loop12
.keyd11:
mov cl, " "
mov [Text + 11], cl
mov si, Text + 11
call PrintVariable
jmp .loop10
.loop12:
mov dh, 2
mov dl, 14
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd12
mov [Text + 12], al
mov si, Text + 12
call PrintVariable
jmp .loop13
.keyd12:
mov cl, " "
mov [Text + 12], cl
mov si, Text + 12
call PrintVariable
jmp .loop11
.loop13:
mov dh, 2
mov dl, 15
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd13
mov [Text + 13], al
mov si, Text + 13
call PrintVariable
jmp .loop14
.keyd13:
mov cl, " "
mov [Text + 13], cl
mov si, Text + 13
call PrintVariable
jmp .loop12
.loop14:
mov dh, 2
mov dl, 16
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd14
mov [Text + 14], al
mov si, Text + 14
call PrintVariable
jmp .loop15
.keyd14:
mov cl, " "
mov [Text + 14], cl
mov si, Text + 14
call PrintVariable
jmp .loop13
.loop15:
mov dh, 2
mov dl, 17
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd15
mov [Text + 15], al
mov si, Text + 15
call PrintVariable
jmp .loop16
.keyd15:
mov cl, " "
mov [Text + 15], cl
mov si, Text + 15
call PrintVariable
jmp .loop14
.loop16:
mov dh, 2
mov dl, 18
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd16
mov [Text + 16], al
mov si, Text + 16
call PrintVariable
jmp .loop17
.keyd16:
mov cl, " "
mov [Text + 16], cl
mov si, Text + 16
call PrintVariable
jmp .loop15
.loop17:
mov dh, 2
mov dl, 19
call SetCursorCoordinates
call CheckClick 
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd17
mov [Text + 17], al
mov si, Text + 17
call PrintVariable
jmp .loop18
.keyd17:
mov cl, " "
mov [Text + 17], cl
mov si, Text + 17
call PrintVariable
jmp .loop16
.loop18:
mov dh, 2
mov dl, 20
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd18
mov [Text + 18], al
mov si, Text + 18
call PrintVariable
jmp .loop19
.keyd18:
mov cl, " "
mov [Text + 18], cl
mov si, Text + 18
call PrintVariable
jmp .loop17
.loop19:
mov dh, 2
mov dl, 21
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd19
mov [Text + 19], al
mov si, Text + 19
call PrintVariable
jmp .loop20
.keyd19:
mov cl, " "
mov [Text + 19], cl
mov si, Text + 19
call PrintVariable
jmp .loop18
.loop20:
mov dh, 2
mov dl, 22
call SetCursorCoordinates
call CheckClick
cmp al, 0x0D
je .keyx
cmp al, 0x08
je .keyd20
mov [Text + 20], al
mov si, Text + 20
call PrintVariable
jmp .loop20
.keyd20:
mov cl, " "
mov [Text + 20], cl
mov si, Text + 20
call PrintVariable
jmp .loop19
.keyx:
ret

ClearVariableInput:
mov dh, 2
mov dl, 4
call SetCursorCoordinates
mov cl, " "
mov [Text + 1], cl
mov [Text + 2], cl
mov [Text + 3], cl
mov [Text + 4], cl
mov [Text + 5], cl
mov [Text + 6], cl
mov [Text + 7], cl
mov [Text + 8], cl
mov [Text + 9], cl
mov [Text + 10], cl
mov [Text + 11], cl
mov [Text + 12], cl
mov [Text + 13], cl
mov [Text + 14], cl
mov [Text + 15], cl
mov [Text + 16], cl
mov [Text + 17], cl
mov [Text + 18], cl
mov [Text + 19], cl
mov [Text + 20], cl
mov dh, 2
mov dl, 4
call SetCursorCoordinates
ret

PrintVariableInput:
mov si, [Text + 1]
call PrintVariable
mov si, [Text + 2]
call PrintVariable
mov si, [Text + 3]
call PrintVariable
mov si, [Text + 4]
call PrintVariable
mov si, [Text + 5]
call PrintVariable
mov si, [Text + 6]
call PrintVariable
mov si, [Text + 7]
call PrintVariable
mov si, [Text + 8]
call PrintVariable
mov si, [Text + 9]
call PrintVariable
mov si, [Text + 10]
call PrintVariable
mov si, [Text + 11]
call PrintVariable
mov si, [Text + 12]
call PrintVariable
mov si, [Text + 13]
call PrintVariable
mov si, [Text + 14]
call PrintVariable
mov si, [Text + 15]
call PrintVariable
mov si, [Text + 16]
call PrintVariable
mov si, [Text + 17]
call PrintVariable
mov si, [Text + 18]
call PrintVariable
mov si, [Text + 19]
call PrintVariable
mov si, [Text + 20]
call PrintVariable
ret
