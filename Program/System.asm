SystemProgram:
call Start2State
mov cl, "S"
mov [ProgramText + 1], cl
mov cl, "y"
mov [ProgramText + 2], cl
mov cl, "s"
mov [ProgramText + 3], cl
mov cl, "t"
mov [ProgramText + 4], cl
mov cl, "e"
mov [ProgramText + 5], cl
mov cl, "m"
mov [ProgramText + 6], cl
mov cl, 0
mov [ProgramText + 7], cl
mov [ProgramText + 8], cl
mov [ProgramText + 9], cl
mov [ProgramText + 10], cl
mov [ProgramText + 11], cl
mov [ProgramText + 12], cl
mov [ProgramText + 13], cl
mov [ProgramText + 14], cl
mov [ProgramText + 15], cl
mov [ProgramText + 16], cl
mov [ProgramText + 17], cl
mov [ProgramText + 18], cl
mov [ProgramText + 19], cl
mov [ProgramText + 20], cl
call Addresator

.Loop:
call Interface
mov dh, 0
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov ax, 'о '
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'си'
call PrintRegisterAX
mov ax, 'ст'
call PrintRegisterAX
mov ax, 'ем'
call PrintRegisterAX
mov ax, 'е '
call PrintRegisterAX
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov AX, '-о'
mov bl, [ColorSHOW]
call PrintRegisterAX
mov ax, ' с'
call PrintRegisterAX
mov ax, 'ис'
call PrintRegisterAX
mov ax, 'те'
call PrintRegisterAX
mov ax, 'ме'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov AX, 'ве'
call PrintRegisterAX
mov ax, 'рс'
call PrintRegisterAX
mov ax, 'ия'
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov si, VersionSystem
call PrintVariable
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'си'
call PrintRegisterAX
mov ax, 'ст'
call PrintRegisterAX
mov ax, 'ем'
call PrintRegisterAX
mov ax, 'а '
call PrintRegisterAX
mov cl, "("
call PrintRegisterCL
mov si, NameSystem
call PrintVariable
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'ко'
call PrintRegisterAX
mov ax, 'мп'
call PrintRegisterAX
mov ax, 'ан'
call PrintRegisterAX
mov ax, 'ия'
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov si, CreatorSystem
call PrintVariable
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov AX, '-к'
call PrintRegisterAX
mov ax, 'ом'
call PrintRegisterAX
mov ax, 'пъ'
call PrintRegisterAX
mov ax, 'ют'
call PrintRegisterAX
mov ax, 'ер'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'би'
call PrintRegisterAX
mov ax, 'тн'
call PrintRegisterAX
mov ax, 'ос'
call PrintRegisterAX
mov ax, 'ть'
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov si, BitSystem
call PrintVariable
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'ре'
call PrintRegisterAX
mov ax, 'жи'
call PrintRegisterAX
mov ax, 'м '
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov si, ModeSystem
call PrintVariable
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'ко'
call PrintRegisterAX
mov ax, 'ди'
call PrintRegisterAX
mov ax, 'ро'
call PrintRegisterAX
mov ax, 'вк'
call PrintRegisterAX
mov ax, 'а '
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov si, EncodingSystem
call PrintVariable
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'пр'
call PrintRegisterAX
mov ax, 'оц'
call PrintRegisterAX
mov ax, 'ес'
call PrintRegisterAX
mov ax, 'со'
call PrintRegisterAX
mov ax, 'р '
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov si, CpuName
call PrintVariable
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
mov AX, '-н'
mov bl, [ColorSHOW]
call PrintRegisterAX
mov ax, 'ас'
call PrintRegisterAX
mov ax, 'тр'
call PrintRegisterAX
mov ax, 'ой'
call PrintRegisterAX
mov ax, 'ки'
call PrintRegisterAX
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'па'
call PrintRegisterAX
mov ax, 'ро'
call PrintRegisterAX
mov ax, 'ль'
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov cl, [PasswordVariable]
call PrintRegisterCL
mov cl, [PasswordVariable + 1]
call PrintRegisterCL
mov cl, [PasswordVariable + 2]
call PrintRegisterCL
mov cl, [PasswordVariable + 3]
call PrintRegisterCL
mov cl, [PasswordVariable + 4]
call PrintRegisterCL
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'цв'
call PrintRegisterAX
mov ax, 'ет'
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov cl, [ColorSHOW]
call PrintRegisterCL
mov cl, [ColorSHOW + 1]
call PrintRegisterCL
mov cl, [ColorSHOW + 2]
call PrintRegisterCL
mov cl, [ColorSHOW + 3]
call PrintRegisterCL
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'им'
call PrintRegisterAX
mov ax, 'я '
call PrintRegisterAX
mov ax, 'по'
call PrintRegisterAX
mov ax, 'ль'
call PrintRegisterAX
mov ax, 'зо'
call PrintRegisterAX
mov ax, 'ва'
call PrintRegisterAX
mov ax, 'те'
call PrintRegisterAX
mov ax, 'ля'
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov cl, [User]
call PrintRegisterCL
mov cl, [User + 1]
call PrintRegisterCL
mov cl, [User + 2]
call PrintRegisterCL
mov cl, [User + 3]
call PrintRegisterCL
mov cl, [User + 4]
call PrintRegisterCL
mov cl, [User + 5]
call PrintRegisterCL
mov cl, [User + 6]
call PrintRegisterCL
mov cl, [User + 7]
call PrintRegisterCL
mov cl, [User + 8]
call PrintRegisterCL
mov cl, [User + 9]
call PrintRegisterCL
mov cl, ")"
call PrintRegisterCL

call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'за'
call PrintRegisterAX
mov ax, 'пи'
call PrintRegisterAX
mov ax, 'си'
call PrintRegisterAX
mov ax, ' п'
call PrintRegisterAX
mov ax, 'ол'
call PrintRegisterAX
mov ax, 'ьз'
call PrintRegisterAX
mov ax, 'ов'
call PrintRegisterAX
mov ax, 'ат'
call PrintRegisterAX
mov ax, 'ел'
call PrintRegisterAX
mov ax, 'я '
call PrintRegisterAX
mov cl, "("
call PrintRegisterCL
mov cl, [Note1 + 1]
call PrintRegisterCL
mov cl, [Note1 + 2]
call PrintRegisterCL
mov cl, [Note1 + 3]
call PrintRegisterCL
mov cl, [Note1 + 4]
call PrintRegisterCL
mov cl, [Note1 + 5]
call PrintRegisterCL
mov cl, [Note1 + 6]
call PrintRegisterCL
mov cl, [Note1 + 7]
call PrintRegisterCL
mov cl, [Note1 + 8]
call PrintRegisterCL
mov cl, [Note1 + 9]
call PrintRegisterCL
mov cl, [Note1 + 10]
call PrintRegisterCL
mov cl, [Note1 + 11]
call PrintRegisterCL
mov cl, [Note1 + 12]
call PrintRegisterCL
mov cl, [Note1 + 13]
call PrintRegisterCL
mov cl, [Note1 + 14]
call PrintRegisterCL
mov cl, [Note1 + 15]
call PrintRegisterCL
mov cl, [Note1 + 16]
call PrintRegisterCL
mov cl, [Note1 + 17]
call PrintRegisterCL
mov cl, [Note1 + 18]
call PrintRegisterCL
mov cl, [Note1 + 19]
call PrintRegisterCL
mov cl, [Note1 + 20]
call PrintRegisterCL
mov cl, [Note1 + 21]
call PrintRegisterCL
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'ку'
call PrintRegisterAX
mov ax, 'рс'
call PrintRegisterAX
mov ax, 'ор'
call PrintRegisterAX
call CursorRightOne
mov cl, "("
call PrintRegisterCL
mov cl, [MixCursor]
call PrintRegisterCL
mov cl, ")"
call PrintRegisterCL
call CursorDownOne
call CursorLeftMax
call CursorRightOne
call CursorRightOne
call CursorRightOne
mov ax, 'эк'
call PrintRegisterAX
mov ax, 'ра'
call PrintRegisterAX
mov ax, 'н '
call PrintRegisterAX
mov cl, "("
call PrintRegisterCL
mov cl, [MixColor]
call PrintRegisterCL
mov cl, ")"
call PrintRegisterCL
mov dh, 22
mov dl, 2
call SetCursorCoordinates
mov ax, 'из'
call PrintRegisterAX
mov ax, 'уч'
call PrintRegisterAX
mov ax, 'ит'
call PrintRegisterAX
mov ax, 'е '
call PrintRegisterAX
mov ax, 'да'
call PrintRegisterAX
mov ax, 'нн'
call PrintRegisterAX
mov ax, 'ые'
call PrintRegisterAX
mov ax, '. '
call PrintRegisterAX

.LoopInput:
call CheckClick
jmp .LoopInput
.key0:
jmp ExitInShel
