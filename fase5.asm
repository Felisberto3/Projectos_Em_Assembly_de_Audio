extern sound_init, sound_play, sound_close
MAX_AMOSTRAS equ 441000
AMPLITUDE equ 4000
TAXA_AMOSTRAGEM equ 44100


section .data
    ficheiro db "musica.bin", 0

section .bss
    bloco resb 16
    bloco1 resw MAX_AMOSTRAS

section .text
gerar_acorde: 
    mov r8, rdi
    mov r10, rdx
    
    xor edi, edi

zero:
    mov word [r8 + rdi*2], 0
    inc edi
    cmp edi, esi
    jb zero

    mov r9d, 6

voz: 
   movzx ecx, word [r10]
   add r10, 2
   cmp ecx, 0
   je proxima_voz

   mov eax, TAXA_AMOSTRAGEM
   xor edx, edx
   div ecx
   mov ecx, eax
   shr eax, 1
   mov r11d, eax

   xor edi, edi
   xor edx, edx

amostra: 
    mov ax, AMPLITUDE
    cmp edx, r11d
    jb somar 
    mov ax, -AMPLITUDE

somar:
    add [r8 + rdi*2], ax
    inc edx
    cmp edx, ecx
    jb seguinte
    xor edx, edx

seguinte:
    inc edi
    cmp edi, esi
    jb amostra

proxima_voz:
    dec r9d
    jnz voz
    ret

global  _start
_start: 

    mov eax, 2
    mov edi, ficheiro
    xor esi, esi
    syscall
    mov r12d, eax

    call sound_init

proximo_bloco:
    xor eax,eax
    mov edi, r12d
    mov esi, bloco
    mov edx, 16
    syscall
    cmp eax, 16
    jne fim

    movss xmm0, [bloco]
    mov eax, TAXA_AMOSTRAGEM
    cvtsi2ss xmm1, eax
    mulss xmm0, xmm1
    cvttss2si ebx, xmm0


    mov rdi, bloco1
    mov esi, ebx
    mov rdx, bloco + 4
    call gerar_acorde

    mov rdi, bloco1 
    mov esi, ebx
    call sound_play
    jmp proximo_bloco

fim: 
    call sound_close
    mov eax, 60
    xor edi, edi
    syscall