% Prolog规则定义祖孙关系

% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 祖父/祖母关系规则：如果X是Y的父/母，且Y是Z的父/母，则X是Z的祖父/祖母
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 祖父关系规则：如果X是男性，X是Z的祖父/祖母，则X是Z的祖父
male(tom).
male(bob).
male(pat).
male(jim).

grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 祖母关系规则：如果X是女性，X是Z的祖父/祖母，则X是Z的祖母
female(ann).
female(liz).

grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).