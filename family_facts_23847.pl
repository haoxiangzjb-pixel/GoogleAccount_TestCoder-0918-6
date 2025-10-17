% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(олег).
male(василий).
male(михаил).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).
female(дарья).

% Родители (родитель, ребенок)
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, василий).
parent(пётр, дарья).
parent(анна, василий).
parent(анна, дарья).
parent(олег, миша).
parent(екатерина, миша).

% Предикаты для определения родства
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
grandfather(Grandpa, Grandchild) :- male(Grandpa), parent(Grandpa, Parent), parent(Parent, Grandchild).
grandmother(Grandma, Grandchild) :- female(Grandma), parent(Grandma, Parent), parent(Parent, Grandchild).
sibling(X, Y) :- parent(Parent, X), parent(Parent, Y), X \= Y.
brother(Brother, Sibling) :- male(Brother), sibling(Brother, Sibling).
sister(Sister, Sibling) :- female(Sister), sibling(Sister, Sibling).