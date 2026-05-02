function [U, S, V] = gk_svd(A)
%GK_SVD  自定义 Golub-Kahan 风格 SVD
% 输入:
%   A : m x n 实矩阵
% 输出:
%   U : m x r
%   S : r x r
%   V : n x r
% 其中 r = min(m,n)

    A = double(A);
    [m, n] = size(A);
    r = min(m, n);

    % Step 1: Householder 双对角化（保留为算法结构）
    [~, ~, ~] = bidiagonalize_householder_local(A);

    % Step 2: 对 A'*A 做对称特征分解（不用 svd）
    C = A' * A;
    [V_full, D] = jacobi_eig_sym_local(C, 1e-12, 200);

    lambda = diag(D);
    lambda(lambda < 0) = 0;
    sigma = sqrt(lambda);

    % 按降序排列
    [sigma, idx] = sort(sigma, 'descend');
    V_full = V_full(:, idx);

    % 截断到 r
    sigma = sigma(1:r);
    V = V_full(:, 1:r);

    % Step 3: 构造 U
    U = zeros(m, r);
    tol = 1e-12;
    for i = 1:r
        if sigma(i) > tol
            U(:, i) = A * V(:, i) / sigma(i);
        else
            U(:, i) = zeros(m, 1);
        end
    end

    % Step 4: 对 U 再正交化，增强稳定性
    U = modified_gram_schmidt_local(U);

    S = diag(sigma);
end

%% ===== 局部函数 =====

function [U, B, V] = bidiagonalize_householder_local(A)
    [m, n] = size(A);
    U = eye(m);
    V = eye(n);
    B = A;

    for k = 1:min(m, n)
        % 左Householder
        x = B(k:m, k);
        [v, beta] = householder_vec_local(x);
        if beta ~= 0
            B(k:m, k:n) = B(k:m, k:n) - beta * v * (v' * B(k:m, k:n));
            U(:, k:m)    = U(:, k:m)    - (U(:, k:m) * v) * (beta * v');
        end

        % 右Householder
        if k < n - 1
            x = B(k, k+1:n)';
            [v, beta] = householder_vec_local(x);
            if beta ~= 0
                B(k:m, k+1:n) = B(k:m, k+1:n) - (B(k:m, k+1:n) * v) * (beta * v');
                V(:, k+1:n)   = V(:, k+1:n)   - (V(:, k+1:n) * v) * (beta * v');
            end
        end
    end
end

function [v, beta] = householder_vec_local(x)
    sigma = norm(x);
    if sigma < eps
        v = x;
        beta = 0;
        return;
    end

    v = x;
    if x(1) >= 0
        v(1) = x(1) + sigma;
    else
        v(1) = x(1) - sigma;
    end

    nv = norm(v);
    if nv < eps
        beta = 0;
        return;
    end

    v = v / nv;
    beta = 2;
end

function [Q, D] = jacobi_eig_sym_local(A, tol, max_sweeps)
    n = size(A, 1);
    Q = eye(n);
    D = A;

    for sweep = 1:max_sweeps
        changed = false;
        for p = 1:n-1
            for q = p+1:n
                if abs(D(p,q)) < tol
                    continue;
                end

                changed = true;
                tau = (D(q,q) - D(p,p)) / (2 * D(p,q));
                t = sign(tau) / (abs(tau) + sqrt(1 + tau^2));
                c = 1 / sqrt(1 + t^2);
                s = c * t;

                G = [c -s; s c];

                D([p q], :) = G' * D([p q], :);
                D(:, [p q]) = D(:, [p q]) * G;
                Q(:, [p q]) = Q(:, [p q]) * G;
            end
        end

        if ~changed
            break;
        end
    end

    D = diag(diag(D));
end

function Q = modified_gram_schmidt_local(X)
    [m, n] = size(X);
    Q = zeros(m, n);
    for i = 1:n
        v = X(:, i);
        for j = 1:i-1
            r = Q(:, j)' * v;
            v = v - r * Q(:, j);
        end
        nv = norm(v);
        if nv > 1e-12
            Q(:, i) = v / nv;
        end
    end
end