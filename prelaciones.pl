% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Zahir Saad
%  Carnet: 21-10600
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)
% Se cumple si A prela directa o indirectamente,si hay un Z intermedio, a B.
prelacion_total(A, B) :- prela(A, B).
prelacion_total(A, B) :- prela(A, Z), prelacion_total(Z, B).

% cadena(?A, ?B, ?Camino)
% El camino es una lista que empieza en A, termina en B, y cada materia prela a la siguiente.
cadena(A, B, [A, B]) :- prela(A, B).
cadena(A, B, [A | Resto]) :- prela(A, Z), cadena(Z, B, Resto).

% no_miembro(+X, +Lista)
% Se cumple si el átomo X no es ningún elemento de la lista de átomos Lista.
no_miembro(_, []).
no_miembro(X, [Cabeza | Cola]) :- X \== Cabeza, no_miembro(X, Cola).

% cadena_segura(+A, ?B, ?Camino)
% Igual que cadena, pero sin repetir materias dentro del camino.
cadena_segura(A, B, Camino) :- cadena_segura_aux(A, B, [A], Camino).

% cadena_segura_aux(?A, ?B, +Visitadas, ?Camino)
% Predicado auxiliar que lleva la lista de materias ya visitadas para evitar ciclos.
cadena_segura_aux(A, B, Visitadas, [A, B]) :- 
    prela(A, B), 
    no_miembro(B, Visitadas).
cadena_segura_aux(A, B, Visitadas, [A | Resto]) :- 
    prela(A, Z), 
    no_miembro(Z, Visitadas), 
    cadena_segura_aux(Z, B, [Z | Visitadas], Resto).