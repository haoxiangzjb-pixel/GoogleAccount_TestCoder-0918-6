function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能有无穷解或无解');
    end
    
    % 检查矩阵的条件数，判断是否为病态矩阵
    cond_A = cond(A);
    if cond_A > 1e12
        warning('系数矩阵接近奇异，解可能不准确');
    end
    
    % 求解线性方程组
    solution = A \ b;  % 使用MATLAB的左除运算符求解
    
    % 验证解的正确性
    residual = A * solution - b;
    fprintf('解的残差范数: %f\n', norm(residual));
end

% 示例用法
% A = [2, 1, 1; 1, 3, 2; 1, 0, 0];
% b = [4; 5; 1];
% x = solve_linear_system(A, b);
% disp(x);