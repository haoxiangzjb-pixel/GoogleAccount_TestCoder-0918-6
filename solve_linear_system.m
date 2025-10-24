function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的秩以确定解的存在性
    rank_A = rank(A);
    augmented_matrix = [A, b];
    rank_aug = rank(augmented_matrix);
    
    if rank_A ~= rank_aug
        error('线性方程组无解');
    elseif rank_A < n
        warning('线性方程组有无穷多解，返回一个特解');
    end
    
    % 使用MATLAB内置函数求解线性方程组
    % 使用左除运算符（更稳定）
    x = A \ b;
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-10
        warning('解的精度较低，残差为: %f', residual);
    end
end

% 示例用法
function example_usage()
    fprintf('线性方程组求解示例:\n');
    
    % 示例1: 三元线性方程组
    % 2x + 3y + z = 1
    % x + 4y + 2z = 2
    % 3x + y + 5z = 3
    A1 = [2, 3, 1;
          1, 4, 2;
          3, 1, 5];
    b1 = [1; 2; 3];
    
    fprintf('示例1:\n');
    fprintf('系数矩阵 A = \n');
    disp(A1);
    fprintf('常数向量 b = \n');
    disp(b1);
    
    try
        x1 = solve_linear_system(A1, b1);
        fprintf('解向量 x = \n');
        disp(x1);
        fprintf('验证 A*x = \n');
        disp(A1 * x1);
        fprintf('原向量 b = \n');
        disp(b1);
    catch ME
        fprintf('求解出错: %s\n', ME.message);
    end
    
    % 示例2: 奇异矩阵（无唯一解）
    fprintf('\n示例2 (奇异矩阵):\n');
    A2 = [1, 2;
          2, 4];  % 行列式为0的矩阵
    b2 = [3; 6];
    
    fprintf('系数矩阵 A = \n');
    disp(A2);
    fprintf('常数向量 b = \n');
    disp(b2);
    
    try
        x2 = solve_linear_system(A2, b2);
        fprintf('解向量 x = \n');
        disp(x2);
    catch ME
        fprintf('求解出错: %s\n', ME.message);
    end
end