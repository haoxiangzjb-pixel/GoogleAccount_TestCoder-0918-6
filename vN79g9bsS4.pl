% База фактов о семье

% Определение родительских отношений
parent(ann, james).
parent(ann, rick).
parent(ann, liz).
parent(fred, james).
parent(fred, rick).
parent(fred, liz).
parent(james, lisa).
parent(james, paul).
parent(helen, lisa).
parent(helen, paul).
parent(rick, emma).
parent(liz, tom).
parent(liz, sarah).
parent(paul, john).

% Определение пола
male(james).
male(rick).
male(fred).
male(tom).
male(paul).
male(john).

female(ann).
female(liz).
female(helen).
female(emma).
female(sarah).
female(lisa).

% Правила для определения отца и матери
father(Father, Child) :-
    parent(Father, Child),
    male(Father).

mother(Mother, Child) :-
    parent(Mother, Child),
    female(Mother).

% Правило для определения братьев и сестер
sibling(X, Y) :-
    parent(Parent, X),
    parent(Parent, Y),
    X \= Y.