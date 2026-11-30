% =========================================================
% Menor caminho do cavalo no tabuleiro de xadrez (BFS)
%
% Estado   : Col/Lin, com Col e Lin em 1..8
% Sucessor : os (até) 8 saltos em L a partir da casa atual
% Objetivo : chegar à casa de destino
% Fila     : lista de caminhos, cada um guardado ao contrário
%            (a cabeça é a casa mais recente)
% =========================================================

% ---------------------------------------------------------
% Movimentos possíveis do cavalo: deslocamento (DCol, DLin)
% ---------------------------------------------------------
movimento( 1,  2).
movimento( 2,  1).
movimento( 2, -1).
movimento( 1, -2).
movimento(-1, -2).
movimento(-2, -1).
movimento(-2,  1).
movimento(-1,  2).

% ---------------------------------------------------------
% Casa dentro do tabuleiro?
% ---------------------------------------------------------
casa_valida(C/L) :-
    integer(C), integer(L),
    C >= 1, C =< 8,
    L >= 1, L =< 8.

% ---------------------------------------------------------
% sucessor(+Casa, -Proxima): um salto legal do cavalo
% ---------------------------------------------------------
sucessor(C/L, C2/L2) :-
    movimento(DC, DL),
    C2 is C + DC,
    L2 is L + DL,
    casa_valida(C2/L2).


% ---------------------------------------------------------
% menor_caminho(+Origem, +Destino, -Caminho)
% Caminho é a lista de casas da origem ao destino (inclusive).
% Falha se alguma casa for inválida.
% ---------------------------------------------------------
menor_caminho(Origem, Destino, Caminho) :-
    casa_valida(Origem),
    casa_valida(Destino),
    bfs([[Origem]], [Origem], Destino, CaminhoInvertido),
    reverse(CaminhoInvertido, Caminho).

% ---------------------------------------------------------
% bfs(+Fila, +Visitados, +Destino, -Solucao)
%
% Caso 1: o caminho da frente da fila já termina no destino.
%         Como a fila é FIFO, ele é o mais curto.
% Caso 2: expande a frente da fila e coloca os novos
%         caminhos no FIM da fila (é isso que faz ser BFS).
% Fila vazia: não há clausula, então a busca falha.
% ---------------------------------------------------------
bfs([[Destino|Resto]|_], _, Destino, [Destino|Resto]) :- !.
bfs([[Atual|Resto]|Fila], Visitados, Destino, Solucao) :-
    findall(Prox,
            ( sucessor(Atual, Prox),
              \+ memberchk(Prox, Visitados) ),
            Novos),
    append(Visitados, Novos, Visitados2),
    findall([Prox, Atual|Resto], member(Prox, Novos), NovosCaminhos),
    append(Fila, NovosCaminhos, Fila2),
    bfs(Fila2, Visitados2, Destino, Solucao).

% ---------------------------------------------------------
% Número de saltos do menor caminho
% ---------------------------------------------------------
num_saltos(Origem, Destino, N) :-
    menor_caminho(Origem, Destino, Caminho),
    length(Caminho, Tam),
    N is Tam - 1.