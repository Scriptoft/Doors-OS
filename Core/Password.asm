Password:
call StartState
mov cl, 0
mov [ShelText + 1], cl
mov [ShelText + 2], cl
mov [ShelText + 3], cl
mov [ShelText + 4], cl
mov [ShelText + 5], cl
mov [ShelText + 6], cl
mov [ShelText + 7], cl
mov [ShelText + 8], cl
mov [ShelText + 9], cl
mov [ShelText + 10], cl
mov [ShelText + 11], cl
mov [ShelText + 12], cl
mov [ShelText + 13], cl
mov [ShelText + 14], cl
mov [ShelText + 15], cl
mov [ShelText + 16], cl
mov [ShelText + 17], cl
mov [ShelText + 18], cl
mov [ShelText + 19], cl
mov [ShelText + 20], cl
call Addresator
mov cl, 0
mov [SectionText + 1], cl
mov [SectionText + 2], cl
mov [SectionText + 3], cl
mov [SectionText + 4], cl
mov [SectionText + 5], cl
mov [SectionText + 6], cl
mov [SectionText + 7], cl
mov [SectionText + 8], cl
mov [SectionText + 9], cl
mov [SectionText + 10], cl
mov [SectionText + 11], cl
mov [SectionText + 12], cl
mov [SectionText + 13], cl
mov [SectionText + 14], cl
mov [SectionText + 15], cl
mov [SectionText + 16], cl
mov [SectionText + 17], cl
mov [SectionText + 18], cl
mov [SectionText + 19], cl
mov [SectionText + 20], cl
call Addresator
mov cl, 0
mov [ProgramText + 1], cl
mov [ProgramText + 2], cl
mov [ProgramText + 3], cl
mov [ProgramText + 4], cl
mov [ProgramText + 5], cl
mov [ProgramText + 6], cl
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
mov ax, 'па'
mov bl, [ColorSHOW + 2]
call PrintRegisterAX
mov ax, 'ро'
call PrintRegisterAX
mov ax, 'ль'
call PrintRegisterAX
mov dh, 2
mov dl, 1
call SetCursorCoordinates
call CursorRightOne
mov cl, '|'
mov bl, [ColorSHOW]
call PrintRegisterCL
mov dh, 4
mov dl, 2
call SetCursorCoordinates
mov ax, 'вв'
call PrintRegisterAX
mov ax, 'ед'
call PrintRegisterAX
mov ax, 'ит'
call PrintRegisterAX
mov ax, 'е '
call PrintRegisterAX
mov ax, 'па'
call PrintRegisterAX
mov ax, 'ро'
call PrintRegisterAX
mov ax, 'ль'
call PrintRegisterAX
mov ax, ' д'
call PrintRegisterAX
mov ax, 'ля'
call PrintRegisterAX
mov ax, ' в'
call PrintRegisterAX
mov ax, 'хо'
call PrintRegisterAX
mov ax, 'да'
call PrintRegisterAX
mov ax, ' в'
call PrintRegisterAX
mov ax, ' п'
call PrintRegisterAX
mov ax, 'ро'
call PrintRegisterAX
mov ax, 'фи'
call PrintRegisterAX
mov ax, 'ль'
call PrintRegisterAX
call CursorRightOne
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
.LoopInput:
call Input
call PrintVariableInput
mov cl, [Text + 1]
cmp cl, [PasswordVariable]
jne Switch
mov cl, [Text + 2]
cmp cl, [PasswordVariable + 1]
jne Switch
mov cl, [Text + 3]
cmp cl, [PasswordVariable + 2]
jne Switch
mov cl, [Text + 4]
cmp cl, [PasswordVariable + 3]
jne Switch
mov cl, [Text + 5]
cmp cl, [PasswordVariable + 4]
jne Switch
mov cl, [Text + 6]
cmp cl, " "
jne Switch
mov cl, [Text + 7]
cmp cl, " "
jne Switch
mov cl, [Text + 8]
cmp cl, " "
jne Switch
mov cl, [Text + 9]
cmp cl, " "
jne Switch
mov cl, [Text + 10]
cmp cl, " "
jne Switch
mov cl, [Text + 11]
cmp cl, " "
jne Switch
mov cl, [Text + 12]
cmp cl, " "
jne Switch
mov cl, [Text + 13]
cmp cl, " "
jne Switch
mov cl, [Text + 14]
cmp cl, " "
jne Switch
mov cl, [Text + 15]
cmp cl, " "
jne Switch
mov cl, [Text + 16]
cmp cl, " "
jne Switch
mov cl, [Text + 17]
cmp cl, " "
jne Switch
mov cl, [Text + 18]
cmp cl, " "
jne Switch
mov cl, [Text + 19]
cmp cl, " "
jne Switch
mov cl, [Text + 20]
cmp cl, " "
jne Switch
call ClearVariableInput

mov ax, Desktop
mov [Shel], ax
jmp ExitInShel
