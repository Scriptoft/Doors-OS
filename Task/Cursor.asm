CursorLeftOne:
mov ah, 0x03
mov bh, 0
int 0x10
dec dl
mov ah, 0x02
int 0x10
ret
CursorRightOne:
mov ah, 0x03
mov bh, 0
int 0x10
inc dl
mov ah, 0x02
int 0x10
ret
CursorUpOne:
mov ah, 0x03
mov bh, 0
int 0x10
dec dh
mov ah, 0x02
int 0x10
ret
CursorDownOne:
mov ah, 0x03
mov bh, 0
int 0x10
inc dh
mov ah, 0x02
int 0x10
ret
CursorLeftMax:
mov ah, 0x03
mov bh, 0
int 0x10
mov dl, 0
mov ah, 0x02
int 0x10
ret
CursorRightMax:
mov ah, 0x03
mov bh, 0
int 0x10
mov dl, 80
mov ah, 0x02
int 0x10
ret
CursorUpMax:
mov ah, 0x03
mov bh, 0
int 0x10
mov dh, 0
mov ah, 0x02
int 0x10
ret
CursorDownMax:
mov ah, 0x03
mov bh, 0
int 0x10
mov dh, 24
mov ah, 0x02
int 0x10
ret
CursorDel:
mov cl, "d"
mov [MixCursor], cl
push ax
push cx
mov ah, 01h
mov ch, 0x20
mov cl, 0x00
int 10h
pop cx
pop ax
mov cl, " "
mov [TextCursor], cl
ret
CursorMini:
mov cl, "m"
mov [MixCursor], cl
push ax
push cx
mov ah, 01h
mov ch, 0x06
mov cl, 0x07
int 10h
pop cx
pop ax
mov cl, " "
mov [TextCursor], cl
ret
CursorBig:
mov cl, "b"
mov [MixCursor], cl
push ax
push cx
mov ah, 01h
mov ch, 0x00
mov cl, 0x07
int 10h
pop cx
pop ax
mov cl, " "
mov [TextCursor], cl
ret
CursorText:
mov cl, "t"
mov [MixCursor], cl
call CursorDel
mov cl, ">"
mov [TextCursor], cl
ret
CursorMix:
mov cl, [MixCursor]
cmp cl, "d"
je CursorDel
cmp cl, "m"
je CursorMini
cmp cl, "b"
je CursorBig
cmp cl, "t"
je CursorText
ret
SetCursorCoordinates:
mov ah, 0x02
mov bh, 0
int 0x10
ret
