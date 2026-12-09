Variable:
mov di, CpuName
mov eax, 0x80000002
cpuid
mov [di], eax
mov [di+4], ebx
mov [di+8], ecx
mov [di+12], edx
add di, 16
mov eax, 0x80000003
cpuid
mov [di], eax
mov [di+4], ebx
mov [di+8], ecx
mov [di+12], edx
add di, 16
mov eax, 0x80000004
cpuid
mov [di], eax
mov [di+4], ebx
mov [di+8], ecx
mov [di+12], edx
mov byte [CpuName + 48], 0
call Addresator
ret
Addresator:
mov si,User
mov di, Address
.1copy1:
lodsb
test al,al
jz .1done1
stosb
jmp .1copy1
.1done1:
mov si,ShelText
.1copy2:
lodsb
stosb
test al,al
jnz .1copy2

mov si,Address
mov di,Address
.2copy1:
lodsb
test al,al
jz .2done1
stosb
jmp .2copy1
.2done1:
mov si,SectionText
.2copy2:
lodsb
stosb
test al,al
jnz .2copy2

mov si,Address
mov di,Address
.3copy1:
lodsb
test al,al
jz .3done1
stosb
jmp .3copy1
.3done1:
mov si,ProgramText
.3copy2:
lodsb
stosb
test al,al
jnz .3copy2
ret

CpuName: times 49 db 0
ShelText: db "\", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
SectionText: db "\", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
ProgramText: db "\", 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
VersionSystem: db 'RESTART 1.1', 0
NameSystem: db 'Doors OS', 0
CreatorSystem: db 'Scriptoft', 0
BitSystem: db '16 bit', 0
ModeSystem: db 'Real Mode', 0
EncodingSystem: db 'OEM 866 кирилица', 0
ColorSHOW db "OL/*"
DownPanel db 0
WaitUser db 0x1B
Shel dw Password
Takt dw TMKS
Program dw Password
SectionVariable dw ToolsSection
Text db '                     ', 0
Note1 db ' 1                  1', 0
Note2 db ' 2                  2', 0
User db 'User-doors', 0
AXVariable: db 'AX', 0
TextCursor: db ' ', 0
MixCursor: db 't', 0
PasswordVariable: db '12345', 0
StateVariable: db 0 ; 0 это экран пасворд 1 это сейчас открыт шелл, 2 это открыт раздел, 3 это открыта программа.
Flesh db 'SSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSS', 0 
num db 0
str_buf db 0,0,0
MixColor db "n", 0
times 512 db 0
Address times 512 db 0
