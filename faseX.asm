extern sound_init, sound_play, sound_close
global _start

section .data
    ; Dados do programa
    ...

section .text
_start:
    call sound_init

    ; Gerar as amostras do primeiro bloco
    ...

    mov rdi, bloco1
    mov esi, 44100
    call sound_play

    ; Gerar as amostras do segundo bloco
    ...

    mov rdi, bloco2
    mov esi, 22050
    call sound_play

    call sound_close

    ; Terminar o programa
    ...