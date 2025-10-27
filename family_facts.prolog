% Family facts in Prolog
% Parents
parent(alex, bob).
parent(alex, carol).
parent(betty, bob).
parent(betty, carol).
parent(david, eve).
parent(david, frank).
parent(diana, eve).
parent(diana, frank).
parent(bob, grace).
parent(bob, heidi).
parent(carol, iris).
parent(carol, jack).

% Gender
male(alex).
male(bob).
male(david).
male(frank).
male(jack).
female(betty).
female(carol).
female(eve).
female(grace).
female(heidi).
female(iris).

% Relationships
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).