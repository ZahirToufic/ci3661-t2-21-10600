% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Zahir Saad
%  Carnet: 21-10600
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Es true si Comprimida es la codificación por longitud de corridas de Lista.
comprimir([], []).
comprimir([X|Xs], [X-N|Cs]) :-
    contar(X, Xs, N0, Resto),
    N is N0 + 1,
    comprimir(Resto, Cs).

% contar(+Elemento, +Lista, -Cantidad, -Resto)
% Predicado auxiliar. Cuenta cuantas veces aparece Elemento al inicio de Lista 
% y devuelve lo que sobra en Resto.
contar(_, [], 0, []).
contar(X, [X|Xs], N, Resto) :-
    contar(X, Xs, N0, Resto),
    N is N0 + 1.
contar(X, [Y|Ys], 0, [Y|Ys]) :-
    X \== Y.


% expandir(+Comprimida, ?Lista)
% Es cierto si Lista es la expansión de la lista de pares Comprimida.
% Falla si alguna cantidad no es positiva.
expandir([], []).
expandir([X-N|Cs], L) :-
    N > 0,
    replicar(X, N, L1),
    expandir(Cs, L2),
    append(L1, L2, L).

% replicar(+Elemento, +Cantidad, -Lista)
% Predicado auxiliar. Crea una lista con Cantidad copias de Elemento.
replicar(_, 0, []).
replicar(X, N, [X|Xs]) :-
    N > 0,
    N1 is N - 1,
    replicar(X, N1, Xs).
