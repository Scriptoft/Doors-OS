Interface:
mov dh, 0
mov dl, 0
call SetCursorCoordinates
mov cl, ' '
mov bl, [ColorSHOW]
call PrintRegisterCLWholeScreen
mov dh, 1
mov dl, 0
call SetCursorCoordinates

mov si, 0
.BackgroundContourLeft:
mov cl, 'Û'
mov bl, [ColorSHOW + 1]
call PrintRegisterCLNotCursorRight
call CursorDownOne
inc si
cmp si, 24
je .ExitBackgroundContourLeft
jmp .BackgroundContourLeft
.ExitBackgroundContourLeft:


mov dh, 1
mov dl, 79
call SetCursorCoordinates

mov si, 0
.BackgroundContourRight:
mov cl, 'Û'
mov bl, [ColorSHOW + 1]
call PrintRegisterCLNotCursorRight
call CursorDownOne
inc si
cmp si, 24
je .ExitBackgroundContourRight
jmp .BackgroundContourRight
.ExitBackgroundContourRight:


mov dh, 0
mov dl, 0
call SetCursorCoordinates
mov si, 0
.LoopTitlePanel:
mov cl, ' '
mov bl, [ColorSHOW + 2]
call PrintRegisterCL
inc si
cmp si, 80
je .ExitTitlePanel
jmp .LoopTitlePanel
.ExitTitlePanel:
mov dh, 0
mov dl, 0
call SetCursorCoordinates
mov cl, 'Û'
mov bl, [ColorSHOW + 3]
call PrintRegisterCL
mov dh, 0
mov dl, 79
call SetCursorCoordinates
mov cl, 'Û'
mov bl, [ColorSHOW + 3]
call PrintRegisterCL

mov dh, 24
mov dl, 0
call SetCursorCoordinates
mov si, 0
.LoopDownPanel:
mov cl, ' '
mov bl, [ColorSHOW + 2]
call PrintRegisterCL
inc si
cmp si, 80
je .ExitDownPanel
jmp .LoopDownPanel
.ExitDownPanel:
mov dh, 24
mov dl, 0
call SetCursorCoordinates
mov cl, 'Û'
mov bl, [ColorSHOW + 3]
call PrintRegisterCL
mov dh, 24
mov dl, 2
call SetCursorCoordinates
mov ax, ' ¤'
call PrintRegisterAX
mov ax, 'à¥'
call PrintRegisterAX
mov ax, 'á '
call PrintRegisterAX
mov cl, "("
call PrintRegisterCL
mov si, Address
call PrintVariable
mov cl, ")"
call PrintRegisterCL
mov dh, 24
mov dl, 79
call SetCursorCoordinates
mov cl, 'Û'
mov bl, [ColorSHOW + 3]
call PrintRegisterCL

ret

