Color:
; проверка курсор корня Color
mov cl, [Text + 7]
cmp cl, 'B'
jne .notBGSwapTP
mov cl, [Text + 8]
cmp cl, 'G'
jne .notBGSwapTP
mov cl, [Text + 9]
cmp cl, 'S'
jne .notBGSwapTP
mov cl, [Text + 10]
cmp cl, 'w'
jne .notBGSwapTP
mov cl, [Text + 11]
cmp cl, 'a'
jne .notBGSwapTP
mov cl, [Text + 12]
cmp cl, 'p'
jne .notBGSwapTP
mov cl, [Text + 13]
cmp cl, 'T'
jne .notBGSwapTP
mov cl, [Text + 14]
cmp cl, 'P'
jne .notBGSwapTP
mov cl, [Text + 15]
cmp cl, ' '
jne .notBGSwapTP
mov cl, [Text + 16]
cmp cl, ' '
jne .notBGSwapTP
mov cl, [Text + 17]
cmp cl, ' '
jne .notBGSwapTP
mov cl, [Text + 18]
cmp cl, ' '
jne .notBGSwapTP
mov cl, [Text + 19]
cmp cl, ' '
jne .notBGSwapTP
mov cl, [Text + 20]
cmp cl, ' '
jne .notBGSwapTP
call BGSwapTP
.notBGSwapTP:
; проверка курсор корня Color
mov cl, [Text + 7]
cmp cl, 'B'
jne .notBGTextLight
mov cl, [Text + 8]
cmp cl, 'G'
jne .notBGTextLight
mov cl, [Text + 9]
cmp cl, 'T'
jne .notBGTextLight
mov cl, [Text + 10]
cmp cl, 'e'
jne .notBGTextLight
mov cl, [Text + 11]
cmp cl, 'x'
jne .notBGTextLight
mov cl, [Text + 12]
cmp cl, 't'
jne .notBGTextLight
mov cl, [Text + 13]
cmp cl, 'L'
jne .notBGTextLight
mov cl, [Text + 14]
cmp cl, 'i'
jne .notBGTextLight
mov cl, [Text + 15]
cmp cl, 'g'
jne .notBGTextLight
mov cl, [Text + 16]
cmp cl, 'h'
jne .notBGTextLight
mov cl, [Text + 17]
cmp cl, 't'
jne .notBGTextLight
mov cl, [Text + 18]
cmp cl, ' '
jne .notBGTextLight
mov cl, [Text + 19]
cmp cl, ' '
jne .notBGTextLight
mov cl, [Text + 20]
cmp cl, ' '
jne .notBGTextLight
call BGTextLight
.notBGTextLight:

; проверка курсор корня Color
mov cl, [Text + 7]
cmp cl, 'B'
jne .notBG
mov cl, [Text + 8]
cmp cl, 'a'
jne .notBG
mov cl, [Text + 9]
cmp cl, 'c'
jne .notBG
mov cl, [Text + 10]
cmp cl, 'k'
jne .notBG
mov cl, [Text + 11]
cmp cl, 'g'
jne .notBG
mov cl, [Text + 12]
cmp cl, 'r'
jne .notBG
mov cl, [Text + 13]
cmp cl, 'o'
jne .notBG
mov cl, [Text + 14]
cmp cl, 'u'
jne .notBG
mov cl, [Text + 15]
cmp cl, 'n'
jne .notBG
mov cl, [Text + 16]
cmp cl, 'd'
jne .notBG
mov cl, [Text + 17]
cmp cl, ' '
jne .notBG
jmp .BG
.notBG:
mov cl, [Text + 7]
cmp cl, 'T'
jne .notTP
mov cl, [Text + 8]
cmp cl, 'i'
jne .notTP
mov cl, [Text + 9]
cmp cl, 't'
jne .notTP
mov cl, [Text + 10]
cmp cl, 'l'
jne .notTP
mov cl, [Text + 11]
cmp cl, 'e'
jne .notTP
mov cl, [Text + 12]
cmp cl, 'P'
jne .notTP
mov cl, [Text + 13]
cmp cl, 'a'
jne .notTP
mov cl, [Text + 14]
cmp cl, 'n'
jne .notTP
mov cl, [Text + 15]
cmp cl, 'e'
jne .notTP
mov cl, [Text + 16]
cmp cl, 'l'
jne .notTP
mov cl, [Text + 17]
cmp cl, ' '
jne .notTP
jmp .TP
.notTP:
jmp .ExitColor
.BG:
mov cl, [Text + 18]
cmp cl, 'R'
jne .NotBackgroundRed
mov cl, [Text + 19]
cmp cl, '1'
jne .NotBackgroundRed
mov cl, [Text + 20]
cmp cl, ' '
jne .NotBackgroundRed
call SetColorBackgroundRed
.NotBackgroundRed:
mov cl, [Text + 18]
cmp cl, 'B'
jne .NotBackgroundBlue
mov cl, [Text + 19]
cmp cl, '1'
jne .NotBackgroundBlue
mov cl, [Text + 20]
cmp cl, ' '
jne .NotBackgroundBlue
call SetColorBackgroundBlue
.NotBackgroundBlue:
mov cl, [Text + 18]
cmp cl, 'G'
jne .NotBackgroundGreen
mov cl, [Text + 19]
cmp cl, '1'
jne .NotBackgroundGreen
mov cl, [Text + 20]
cmp cl, ' '
jne .NotBackgroundGreen
call SetColorBackgroundGreen
.NotBackgroundGreen:
mov cl, [Text + 18]
cmp cl, 'B'
jne .NotBackgroundBlack
mov cl, [Text + 19]
cmp cl, '2'
jne .NotBackgroundBlack
mov cl, [Text + 20]
cmp cl, ' '
jne .NotBackgroundBlack
call SetColorBackgroundBlack
.NotBackgroundBlack:
mov cl, [Text + 18]
cmp cl, 'W'
jne .NotBackgroundWhite
mov cl, [Text + 19]
cmp cl, '1'
jne .NotBackgroundWhite
mov cl, [Text + 20]
cmp cl, ' '
jne .NotBackgroundWhite
call SetColorBackgroundWhite
.NotBackgroundWhite:
jmp .ExitColor
.TP:
mov cl, [Text + 18]
cmp cl, 'R'
jne .NotTitlePanelRed
mov cl, [Text + 19]
cmp cl, '1'
jne .NotTitlePanelRed
mov cl, [Text + 20]
cmp cl, ' '
jne .NotTitlePanelRed
call SetColorTitlePanelRed
.NotTitlePanelRed:
mov cl, [Text + 18]
cmp cl, 'B'
jne .NotTitlePanelBlue
mov cl, [Text + 19]
cmp cl, '1'
jne .NotTitlePanelBlue
mov cl, [Text + 20]
cmp cl, ' '
jne .NotTitlePanelBlue
call SetColorTitlePanelBlue
.NotTitlePanelBlue:
mov cl, [Text + 18]
cmp cl, 'G'
jne .NotTitlePanelGreen
mov cl, [Text + 19]
cmp cl, '1'
jne .NotTitlePanelGreen
mov cl, [Text + 20]
cmp cl, ' '
jne .NotTitlePanelGreen
call SetColorTitlePanelGreen
.NotTitlePanelGreen:
mov cl, [Text + 18]
cmp cl, 'B'
jne .NotTitlePanelBlack
mov cl, [Text + 19]
cmp cl, '2'
jne .NotTitlePanelBlack
mov cl, [Text + 20]
cmp cl, ' '
jne .NotTitlePanelBlack
call SetColorTitlePanelBlack
.NotTitlePanelBlack:
mov cl, [Text + 18]
cmp cl, 'W'
jne .NotTitlePanelWhite
mov cl, [Text + 19]
cmp cl, '1'
jne .NotTitlePanelWhite
mov cl, [Text + 20]
cmp cl, ' '
jne .NotTitlePanelWhite
call SetColorTitlePanelWhite
.NotTitlePanelWhite:
jmp .ExitColor
.ExitColor:
call ClearVariableInput
ret