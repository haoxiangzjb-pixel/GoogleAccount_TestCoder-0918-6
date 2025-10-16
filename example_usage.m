% 示例：使用 solve_linear_system 函数求解线性方程组
%
% 例如，求解方程组：
% 2x + y = 3
% x - y = 0

% 定义系数矩阵 A 和常数向量 b
A = [2, 1; 1, -1];
b = [3; 0];

% 调用函数求解
x = solve_linear_system(A, b);

% 显示结果
fprintf('方程组的解为:\n');
fprintf('x1 = %.2f\n', x(1));
fprintf('x2 = %.2f\n', x(2));

% 验证解的正确性
residual = A * x - b;
fprintf('残差向量: [%.2e, %.2e]\n', residual(1), residual(2));

% 示例2：求解三元线性方程组
% x + 2y + 3z = 14
% 2x + y + z = 8
% 3x + y + 2z = 11

fprintf('\n示例2：三元线性方程组\n');
A2 = [1, 2, 3; 2, 1, 1; 3, 1, 2];
b2 = [14; 8; 11];
x2 = solve_linear_system(A2, b2);

fprintf('方程组的解为:\n');
fprintf('x = %.2f, y = %.2f, z = %.2f\n', x2(1), x2(2), x2(3));

% 验证解的正确性
residual2 = A2 * x2 - b2;
fprintf('残差向量: [%.2e, %.2e, %.2e]\n', residual2(1), residual2(2), residual2(3));