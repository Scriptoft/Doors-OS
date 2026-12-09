org 0x8000
Loader:
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7C00  ; вместо 0x0A800
call Variable
call FontRussianOne
call FleshRead
call CursorMix
call ColorMix
jmp Password
; ядро коре (не болезнь корь)
%include "Core\Desktop.asm" ; какашка
%include "Core\Password.asm" ; какашка
; задачи тэск
; УБИРАЮ ГЛУПОСТИ В КОМЕНТАРИЯХ, хотя нет.
%include "Task\Variable.asm" ; понос
%include "Task\Print.asm" ; понос
%include "Task\Font.asm" ; понос
%include "Task\Interface.asm" ; понос
%include "Task\State.asm" ; понос
%include "Task\Cursor.asm" ; понос
%include "Task\Timer.asm" ; понос
%include "Task\Keyboard.asm" ; понос
%include "Task\Input.asm" ; понос
%include "Task\Flesh.asm" ; понос
%include "Task\Color.asm" ; понос
; программки программ
%include "Program\Color.asm" ; пуки
%include "Program\CustomCursor.asm" ; пуки
%include "Program\System.asm" ; пуки
%include "Program\Control.asm" ; пуки
%include "Program\Terminal.asm" ; пуки
%include "Program\Screen.asm" ; пуки
%include "Program\Notepad.asm" ; пуки
; терминал команд
%include "Task\Commands\Perfix.asm" ; амогус
%include "Task\Commands\Jump.asm" ; амогус
%include "Task\Commands\Control.asm" ; амогус
%include "Task\Commands\Color.asm" ; амогус
%include "Task\Commands\Cursor.asm" ; амогус
%include "Task\Commands\Set.asm" ; амогус
%include "Task\Commands\Data.asm" ; амогус
%include "Task\Commands\Screen.asm" ; амогус
; разделы сектион
%include "Program\Section\Customization.asm" ; дули
%include "Program\Section\Tools.asm" ; дули