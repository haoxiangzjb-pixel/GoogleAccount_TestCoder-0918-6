% 定义父子关系
father(john, mike).    % John是Mike的父亲
father(john, lisa).    % John是Lisa的父亲
father(mike, tom).     % Mike是Tom的父亲
father(mike, ann).     % Mike是Ann的父亲
father(tom, jerry).    % Tom是Jerry的父亲

mother(sarah, mike).   % Sarah是Mike的母亲
mother(sarah, lisa).   % Sarah是Lisa的母亲
mother(lisa, emma).    % Lisa是Emma的母亲
mother(ann, ben).      % Ann是Ben的母亲

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- father(X, Y), parent(Y, Z).
grandmother(X, Z) :- mother(X, Y), parent(Y, Z).

% 定义父母关系（从父亲和母亲推导）
parent(X, Y) :- father(X, Y).
parent(X, Y) :- mother(X, Y).