% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖先关系规则
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义祖孙关系规则（祖父或祖母与孙子或孙女的关系）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).

% 通用的祖孙关系（包括祖父母、曾祖父母等）
descendant(X, Y) :- parent(Y, X).
descendant(X, Y) :- parent(Y, Z), descendant(X, Z).

% 测试查询示例：
% ?- grandparent(tom, liz).  % 应该返回 true
% ?- ancestor(tom, jim).     % 应该返回 true
% ?- descendant(jim, tom).  % 应该返回 true