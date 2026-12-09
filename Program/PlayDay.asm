PlayDayProgram:
call Start2State
.Loop:
call Interface
mov dh, 0
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov ax, 'Pl'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'ay'
call PrintRegisterAX
mov ax, ' D'
call PrintRegisterAX
mov ax, 'ay'
call PrintRegisterAX
call CursorRightOne
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov ax, 'тв'
mov bl, [ColorSHOW]
call PrintRegisterAX
mov ax, 'оя'
call PrintRegisterAX
mov ax, ' з'
call PrintRegisterAX
mov ax, 'ад'
call PrintRegisterAX
mov ax, 'ач'
call PrintRegisterAX
mov ax, 'а '
call PrintRegisterAX
mov ax, 'на'
call PrintRegisterAX
mov ax, 'бр'
call PrintRegisterAX
mov ax, 'ат'
call PrintRegisterAX
mov ax, 'ь '
call PrintRegisterAX
mov ax, 'мн'
call PrintRegisterAX
mov ax, 'ог'
call PrintRegisterAX
mov ax, 'о '
call PrintRegisterAX
mov ax, 'ба'
call PrintRegisterAX
mov ax, 'ло'
call PrintRegisterAX
mov ax, 'в.'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'ба'
call PrintRegisterAX
mov ax, 'лы'
call PrintRegisterAX
mov ax, ' т'
call PrintRegisterAX
mov ax, 'ы '
call PrintRegisterAX
mov ax, 'по'
call PrintRegisterAX
mov ax, 'лу'
call PrintRegisterAX
mov ax, 'ча'
call PrintRegisterAX
mov ax, 'еш'
call PrintRegisterAX
mov ax, 'ь '
call PrintRegisterAX
mov ax, 'за'
call PrintRegisterAX
mov ax, 'ве'
call PrintRegisterAX
mov ax, 'рн'
call PrintRegisterAX
mov ax, 'ые'
call PrintRegisterAX
mov ax, ' н'
call PrintRegisterAX
mov ax, 'аж'
call PrintRegisterAX
mov ax, 'ат'
call PrintRegisterAX
mov ax, 'ия'
call PrintRegisterAX
mov ax, '.'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'на'
call PrintRegisterAX
mov ax, 'жм'
call PrintRegisterAX
mov ax, 'и '
call PrintRegisterAX
mov ax, 'на'
call PrintRegisterAX
mov ax, ' к'
call PrintRegisterAX
mov ax, 'но'
call PrintRegisterAX
mov ax, 'пк'
call PrintRegisterAX
mov ax, 'у '
call PrintRegisterAX

mov ax, [num]
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov ax, 'ба'
call PrintRegisterAX
mov ax, 'ло'
call PrintRegisterAX
mov ax, 'в '
call PrintRegisterAX
mov cl, [str_buf]
call PrintRegisterCL
mov cl, [str_buf + 1]
call PrintRegisterCL
mov cl, [str_buf + 2]
call PrintRegisterCL
.LoopInput:
.input1:

mov dh, 2
mov dl, 1
call SetCursorCoordinates
mov si, 1
.input:
call CheckClick
cmp al, 'w'
je .keyw
cmp al, 's'
je .keys
cmp al, 0x0D
je .keyx
jmp .input
.keys:
cmp si, 2
je .input
inc si
call CursorDownOne
jmp .input
.keyw:
cmp si, 1
je .input
dec si
call CursorUpOne
jmp .input
.keyx:
cmp si, 1
je .keyx1
cmp si, 2
je .keyx2
jmp [Program]

.keyx1:
call .Conventr
mov cl, [num]
inc cl
mov [num], cl
jmp [Program]
.keyx2:
call .Conventr
mov cl, [num]
dec cl
mov [num], cl
jmp [Program]
.key0:
jmp ExitInShel

.Conventr:
mov al, [num]
mov bl, 100
xor ah, ah
div bl
add al, '0'
mov [str_buf], al

mov al, ah
mov bl, 10
xor ah, ah
div bl
add al, '0'
mov [str_buf + 1], al
add ah, '0'
mov [str_buf + 2], ah
ret