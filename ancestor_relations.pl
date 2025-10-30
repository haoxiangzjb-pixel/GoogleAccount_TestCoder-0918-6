% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖孙关系：如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).



% 为了更清楚地区分男性和女性，我们可以添加以下规则（可选）
male(tom).
male(bob).
male(jim).

female(ann).
female(liz).
female(pat).

% 父亲关系
father(X, Z) :- parent(X, Z), male(X).

% 母亲关系
mother(X, Z) :- parent(X, Z), female(X).

% 更明确的祖父关系
grandfather(X, Z) :- male(X), grandparent(X, Z).

% 更明确的祖母关系
grandmother(X, Z) :- female(X), grandparent(X, Z).