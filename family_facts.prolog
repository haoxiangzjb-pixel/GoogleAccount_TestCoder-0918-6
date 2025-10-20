% База фактов о семье (Family facts database in Prolog)

% Предикаты для родителей
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Предикаты для пола
female(pam).
female(liz).
female(ann).
female(pat).
male(tom).
male(bob).
male(jim).

% Правила для определения детей
child(X, Y) :- parent(Y, X).

% Правила для определения матерей
mother(X, Y) :- parent(X, Y), female(X).

% Правила для определения отцов
father(X, Y) :- parent(X, Y), male(X).

% Правила для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Правила для определения бабушек и дедушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Правила для определения бабушки
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Правила для определения дедушки
grandfather(X, Z) :- grandparent(X, Z), male(X).

% Правила для определения дяди
uncle(X, Z) :- parent(Y, Z), sibling(Y, X), male(X).

% Правила для определения тети
aunt(X, Z) :- parent(Y, Z), sibling(Y, X), female(X).