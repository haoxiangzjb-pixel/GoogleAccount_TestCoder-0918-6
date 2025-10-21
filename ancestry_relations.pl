% 定义父子/父女关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, david).
parent(tom, sarah).
parent(lisa, ann).
parent(david, bob).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母（祖父母）关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系规则
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义性别基本事实（如果需要的话）
male(john).
male(tom).
male(david).
male(bob).

female(mary).
female(lisa).
female(sarah).
female(ann).