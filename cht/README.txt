==========================================================================
 CHEATS E WIDESCREEN - "Meu OPL"
==========================================================================

 Esta pasta (CHT) guarda os arquivos de cheat (.cht) do OPL.
 Cada arquivo corresponde a um jogo e deve ter o mesmo nome do arquivo
 do jogo, por exemplo:

     CD/Final Fantasy VII.iso  ->  CHT/Final Fantasy VII.cht

 Para usar: selecione o jogo, pressione TRIANGLE (menu do jogo) e entre
 em "Configurações de Cheats". Ative o "Motor de Cheats PS2RD".

--------------------------------------------------------------------------
 FORMATO DO ARQUIVO .cht
--------------------------------------------------------------------------

 Linhas que começam com "#" ou "//" são comentários e são ignoradas.
 Uma linha com dois valores hexadecimais é um código (endereço e valor).
 Qualquer outra linha é o NOME do cheat, seguido dos códigos dele.

 Exemplo:

     # jogo: Meu Exemplo
     Vida infinita
     203A1B10 3F800000
     203A1B14 3F800000

     Munição infinita
     203A1B20 00000BB8

 Observações:
 - Endereço e valor são 8 dígitos hexadecimais cada (ex: 203A1B10 3F800000).
 - Um cheat pode ter vários códigos (uma linha por código).
 - Códigos errados podem travar o jogo: use apenas códigos testados.

--------------------------------------------------------------------------
 WIDESCREEN (16:9)
--------------------------------------------------------------------------

 O OPL já deixa a interface em 16:9 por padrão (Ajustes > Gráficos >
 "Widescreen"). Para os JOGOS em si, é preciso usar patches de widescreen,
 que são arquivos .cht especiais com os endereços de resolução do jogo.

 Cole o patch na pasta CHT com o nome do jogo e ative-o no menu de cheats
 daquele jogo (o patch costuma se chamar "Widescreen" ou "16:9").

 Coleções de patches conhecidas:
 - OPL-CL (sx.sytes.net/oplcl) - lista de compatibilidade e patches
 - Repositórios "OpenPS2Loader_Widescreen_Cheats" e "RiptOPL"
 - PS2RD (ps2rd)

--------------------------------------------------------------------------
 VMC (VIRTUAL MEMORY CARD)
--------------------------------------------------------------------------

 Os memory cards virtuais ficam na pasta VMC (8 MB a 64 MB).
 O OPL cria os arquivos automaticamente quando você configura um VMC
 pelo menu do jogo.

==========================================================================
