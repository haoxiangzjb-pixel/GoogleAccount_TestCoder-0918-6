% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(дмитрий).

% Женщины
female(мария).
female(ольга).
female(екатерина).
female(анна).
female(татьяна).

% Родительские отношения
% Иван и Мария - родители Петра
parent(иван, пётр).
parent(мария, пётр).

% Иван и Мария - родители Ольги
parent(иван, ольга).
parent(мария, ольга).

% Пётр и Екатерина - родители Андрея
parent(пётр, андрей).
parent(екатерина, андрей).

% Пётр и Екатерина - родители Татьяны
parent(пётр, татьяна).
parent(екатерина, татьяна).

% Сергей и Анна - родители Дмитрия
parent(сергей, дмитрий).
parent(анна, дмитрий).

% Браки
married(иван, мария).
married(пётр, екатерина).
married(сергей, анна).

% Правила
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- grandparent(GF, GC), male(GF).
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Bro, Sib) :- sibling(Bro, Sib), male(Bro).
sister(Sis, Sib) :- sibling(Sis, Sib), female(Sis).