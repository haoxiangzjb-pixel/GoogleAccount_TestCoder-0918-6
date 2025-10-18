% 定义父子/父女关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, jack).
parent(tom, ann).
parent(tom, bob).
parent(ann, sam).
parent(bob, rose).

% 定义祖父/祖母关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系规则
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义曾祖父/曾祖母关系（额外功能）
greatgrandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).