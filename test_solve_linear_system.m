% 测试线性方程组求解函数

% 示例1：普通线性方程组
% 2x + y = 3
% x - y = 0
A1 = [2, 1; 1, -1];
b1 = [3; 0];
x1 = solve_linear_system(A1, b1);
fprintf('示例1 - 解为: x = [%.2f, %.2f]^T\n', x1(1), x1(2));

% 验证解
residual1 = A1 * x1 - b1;
fprintf('验证 - A*x - b = [%.2e, %.2e]^T\n', residual1(1), residual1(2));

% 示例2：3x3系统
% x + 2y + 3z = 14
% 2x + 5y + 3z = 22
% 2x + 7y + 4z = 29
A2 = [1, 2, 3; 2, 5, 3; 2, 7, 4];
b2 = [14; 22; 29];
x2 = solve_linear_system(A2, b2);
fprintf('\n示例2 - 解为: x = [%.2f, %.2f, %.2f]^T\n', x2(1), x2(2), x2(3));

% 验证解
residual2 = A2 * x2 - b2;
fprintf('验证 - A*x - b = [%.2e, %.2e, %.2e]^T\n', residual2(1), residual2(2), residual2(3));