% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(виталий).
male(сергей).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(дарья).

% Родительские отношения
parent(иван, пётр).     % Иван - родитель Петра
parent(иван, анна).     % Иван - родитель Анны
parent(мария, пётр).    % Мария - родитель Петра
parent(мария, анна).    % Мария - родитель Анны

parent(пётр, виталий).  % Пётр - родитель Виталия
parent(пётр, екатерина). % Пётр - родитель Екатерины
parent(ольга, виталий). % Ольга - родитель Виталия
parent(ольга, екатерина). % Ольга - родитель Екатерины

parent(андрей, сергей). % Андрей - родитель Сергея
parent(дарья, сергей).  % Дарья - родитель Сергея

% Браки
married(иван, мария).
married(пётр, ольга).
married(андрей, дарья).

% Правила
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

grandparent(GP, GC) :-
    parent(GP, X),
    parent(X, GC).

grandfather(GF, GC) :-
    male(GF),
    grandparent(GF, GC).

grandmother(GM, GC) :-
    female(GM),
    grandparent(GM, GC).

sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

brother(Bro, Sib) :-
    male(Bro),
    sibling(Bro, Sib).

sister(Sis, Sib) :-
    female(Sis),
    sibling(Sis, Sib).