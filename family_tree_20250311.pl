% База фактов Prolog о семье

% Предикаты для определения пола
male(артем).
male(максим).
male(сергей).
male(илья).
female(анна).
female(мария).
female(ольга).
female(екатерина).

% Отношения родитель-ребенок
parent(ольга, артем).
parent(ольга, мария).
parent(сергей, артем).
parent(сергей, мария).
parent(анна, илья).
parent(анна, екатерина).
parent(максим, илья).
parent(максим, екатерина).
parent(артем, илья).
parent(артем, екатерина).

% Правила для определения отношений
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
son(X, Y) :- male(X), parent(Y, X).
daughter(X, Y) :- female(X), parent(Y, X).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).