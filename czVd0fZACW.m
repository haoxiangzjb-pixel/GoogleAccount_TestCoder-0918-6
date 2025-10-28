function [x, flag] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解
%   flag - 求解状态标志 (1表示成功，0表示矩阵奇异，-1表示维度不匹配)

    % 检查输入矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵维度是否匹配
    if size(A, 1) ~= size(A, 2)
        warning('系数矩阵不是方阵，尝试使用最小二乘法求解');
        % 对于非方阵，使用最小二乘法求解
        x = A \ b;
        flag = 1;
        return;
    end
    
    % 检查矩阵是否奇异
    detA = det(A);
    if abs(detA) < eps
        fprintf('警告: 矩阵接近奇异，可能无唯一解 (|det(A)| = %e)\n', abs(detA));
        % 尝试使用伪逆求解
        x = pinv(A) * b;
        flag = 0; % 标记为可能无唯一解
        return;
    end
    
    % 使用左除求解线性方程组 (最稳定的方法)
    x = A \ b;
    flag = 1; % 标记为求解成功
    
    % 验证解的正确性
    residual = norm(A*x - b);
    if residual > sqrt(eps) * norm(b)
        warning('解的残差较大，可能不够精确 (||Ax-b|| = %e)', residual);
    end
end

% 示例用法
function demo()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 三元线性方程组
    % 2x + 3y + z = 1
    % x - y + 2z = 4
    % 3x + y - z = 2
    A1 = [2, 3, 1;
          1, -1, 2;
          3, 1, -1];
    b1 = [1; 4; 2];
    
    fprintf('示例1 - 三元线性方程组:\n');
    disp('系数矩阵 A =');
    disp(A1);
    disp('常数向量 b =');
    disp(b1);
    
    [x1, flag1] = solve_linear_system(A1, b1);
    if flag1 == 1
        fprintf('解: x = [%.4f, %.4f, %.4f]^T\n', x1(1), x1(2), x1(3));
    elseif flag1 == 0
        fprintf('矩阵奇异，使用伪逆得到解: x = [%.4f, %.4f, %.4f]^T\n', x1(1), x1(2), x1(3));
    end
    
    % 示例2: 奇异矩阵
    fprintf('\n示例2 - 奇异矩阵:\n');
    A2 = [1, 2; 2, 4]; % 行列式为0的奇异矩阵
    b2 = [3; 6];
    
    [x2, flag2] = solve_linear_system(A2, b2);
    if flag2 == 0
        fprintf('矩阵奇异，使用伪逆得到解: x = [%.4f, %.4f]^T\n', x2(1), x2(2));
    end
    
    % 示例3: 非方阵 (超定系统)
    fprintf('\n示例3 - 超定线性方程组 (最小二乘解):\n');
    A3 = [1, 1;
          2, 1;
          1, 2];
    b3 = [2; 3; 3];
    
    [x3, flag3] = solve_linear_system(A3, b3);
    fprintf('最小二乘解: x = [%.4f, %.4f]^T\n', x3(1), x3(2));
end