SetColorBackgroundRed:
mov cl, 0x47
mov [ColorSHOW], cl
mov cl, 0x4C
mov [ColorSHOW + 1], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

SetColorBackgroundBlue:
mov cl, 0x17
mov [ColorSHOW], cl
mov cl, 0x19
mov [ColorSHOW + 1], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

SetColorBackgroundGreen:
mov cl, 0x27
mov [ColorSHOW], cl
mov cl, 0x2A
mov [ColorSHOW + 1], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

SetColorBackgroundBlack:
mov cl, 0x07
mov [ColorSHOW], cl
mov cl, 0x08
mov [ColorSHOW + 1], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

SetColorBackgroundWhite:
mov cl, 0x70
mov [ColorSHOW], cl
mov cl, 0x07
mov [ColorSHOW + 1], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

SetColorTitlePanelRed:
mov cl, 0x47
mov [ColorSHOW + 2], cl
mov cl, 0x4C
mov [ColorSHOW + 3], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

SetColorTitlePanelBlue:
mov cl, 0x17
mov [ColorSHOW + 2], cl
mov cl, 0x19
mov [ColorSHOW + 3], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

SetColorTitlePanelGreen:
mov cl, 0x27
mov [ColorSHOW + 2], cl
mov cl, 0x2A
mov [ColorSHOW + 3], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

SetColorTitlePanelBlack:
mov cl, 0x07
mov [ColorSHOW + 2], cl
mov cl, 0x08
mov [ColorSHOW + 3], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

SetColorTitlePanelWhite:
mov cl, 0x70
mov [ColorSHOW + 2], cl
mov cl, 0x07
mov [ColorSHOW + 3], cl
cmp word [0x7DFE], 0xAA55
jne Switch
ret

BGSwapTP:
mov al, [ColorSHOW + 2]
mov ah, [ColorSHOW]
mov [ColorSHOW + 2], ah
mov [ColorSHOW], al
mov al, [ColorSHOW + 3]
mov ah, [ColorSHOW + 1]
mov [ColorSHOW + 3], ah
mov [ColorSHOW + 1], al
cmp word [0x7DFE], 0xAA55
jne Switch
ret

BGTextLight:
mov al, [ColorSHOW + 3]
mov ah, [ColorSHOW + 1]
mov [ColorSHOW + 2], al
mov [ColorSHOW], ah
cmp word [0x7DFE], 0xAA55
jne Switch
ret
LightColor:
mov cl, "l"
mov [MixColor], cl
mov dx, 0x3C8
mov al, 0
out dx, al
inc dx
mov al, 0
out dx, al
mov al, 0
out dx, al
mov al, 0
out dx, al

mov dx, 0x3C8
mov al, 1
out dx, al
inc dx
mov al, 0
out dx, al
mov al, 0
out dx, al
mov al, 60
out dx, al

mov dx, 0x3C8
mov al, 2
out dx, al
inc dx
mov al, 0
out dx, al
mov al, 60
out dx, al
mov al, 0
out dx, al

mov dx, 0x3C8
mov al, 4
out dx, al
inc dx
mov al, 60
out dx, al
mov al, 0
out dx, al
mov al, 0
out dx, al

mov dx, 0x3C8
mov al, 7
out dx, al
inc dx
mov al, 60
out dx, al
mov al, 60
out dx, al
mov al, 60
out dx, al
ret


NormalColor:
mov cl, "n"
mov [MixColor], cl
mov dx, 0x3C8
mov al, 0
out dx, al
inc dx
mov al, 10
out dx, al
mov al, 10
out dx, al
mov al, 10
out dx, al

mov dx, 0x3C8
mov al, 1
out dx, al
inc dx
mov al, 10
out dx, al
mov al, 10
out dx, al
mov al, 55
out dx, al

mov dx, 0x3C8
mov al, 2
out dx, al
inc dx
mov al, 10
out dx, al
mov al, 55
out dx, al
mov al, 10
out dx, al

mov dx, 0x3C8
mov al, 4
out dx, al
inc dx
mov al, 50
out dx, al
mov al, 10
out dx, al
mov al, 10
out dx, al

mov dx, 0x3C8
mov al, 7
out dx, al
inc dx
mov al, 55
out dx, al
mov al, 55
out dx, al
mov al, 55
out dx, al
ret



DarkColor:
mov cl, "d"
mov [MixColor], cl
mov dx, 0x3C8
mov al, 0
out dx, al
inc dx
mov al, 20
out dx, al
mov al, 20
out dx, al
mov al, 20
out dx, al

mov dx, 0x3C8
mov al, 1
out dx, al
inc dx
mov al, 20
out dx, al
mov al, 20
out dx, al
mov al, 50
out dx, al

mov dx, 0x3C8
mov al, 2
out dx, al
inc dx
mov al, 20
out dx, al
mov al, 50
out dx, al
mov al, 20
out dx, al

mov dx, 0x3C8
mov al, 4
out dx, al
inc dx
mov al, 50
out dx, al
mov al, 20
out dx, al
mov al, 20
out dx, al

mov dx, 0x3C8
mov al, 7
out dx, al
inc dx
mov al, 50
out dx, al
mov al, 50
out dx, al
mov al, 50
out dx, al
ret

ColorMix:
mov cl, [MixColor]
cmp cl, "l"
je LightColor
cmp cl, "n"
je NormalColor
cmp cl, "d"
je DarkColor
ret