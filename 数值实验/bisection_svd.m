function [U, S, V] = bisection_svd(A, tol)
%BISECTION_SVD  基于对称三对角 + Sturm序列二分 的 SVD
% 输入:
%   A   : m x n 实矩阵
%   tol : 二分精度，默认 1e-10
% 输出:
%   U, S, V : A ≈ U*S*V'

    if nargin < 2
        tol = 1e-10;
    end

    A = double(A);
    [m, n] = size(A);
    r = min(m, n);

    C = A' * A;
    C = (C + C') / 2;

    % 1. 对称三对角化
    [Qtri, T] = tridiagonalize_sym_local(C);

    % 2. 提取主对角和次对角
    d = diag(T);
    e = diag(T, -1);

    % 3. Sturm 二分求全部特征值
    lambda = zeros(n, 1);
    [gl, gu] = gershgorin_bounds_local(d, e);

    for k = 1:n
        lambda(k) = bisect_kth_eig_local(d, e, k, gl, gu, tol);
    end

    lambda(lambda < 0) = 0;
    [lambda, idx] = sort(lambda, 'descend');
    sigma = sqrt(lambda);

    % 4. 用反幂法求 T 的特征向量
    Z = zeros(n, n);
    for k = 1:n
        Z(:, k) = inverse_iteration_tridiag_local(d, e, lambda(k), tol, 80);
    end

    % 正交化
    Z = modified_gram_schmidt_local(Z);

    % 映射回 C 的特征向量
    Vfull = Qtri * Z;
    Vfull = Vfull(:, idx);

    sigma = sigma(1:r);
    V = Vfull(:, 1:r);

    % 5. 构造 U
    U = zeros(m, r);
    for i = 1:r
        if sigma(i) > 1e-12
            U(:, i) = A * V(:, i) / sigma(i);
        end
    end
    U = modified_gram_schmidt_local(U);

    S = diag(sigma);
end

%% ===== 局部函数 =====

function [Q, T] = tridiagonalize_sym_local(A)
    n = size(A, 1);
    Q = eye(n);
    T = A;

    for k = 1:n-2
        x = T(k+1:n, k);
        [v, beta] = householder_vec_local(x);
        if beta == 0
            continue;
        end

        T(k+1:n, k:n) = T(k+1:n, k:n) - beta * v * (v' * T(k+1:n, k:n));
        T(1:n, k+1:n) = T(1:n, k+1:n) - (T(1:n, k+1:n) * v) * (beta * v');
        Q(:, k+1:n)   = Q(:, k+1:n)   - (Q(:, k+1:n) * v) * (beta * v');
    end

    T = tril(triu(T, -1), 1);
    T = (T + T') / 2;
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

function [gl, gu] = gershgorin_bounds_local(d, e)
    n = length(d);
    gl = inf;
    gu = -inf;
    for i = 1:n
        rad = 0;
        if i > 1
            rad = rad + abs(e(i-1));
        end
        if i < n
            rad = rad + abs(e(i));
        end
        gl = min(gl, d(i) - rad);
        gu = max(gu, d(i) + rad);
    end
end

function cnt = sturm_count_local(d, e, x)
    n = length(d);
    cnt = 0;

    p_prev = 1;
    p_curr = d(1) - x;
    if p_curr < 0
        cnt = cnt + 1;
    end

    for i = 2:n
        if abs(p_curr) < 1e-14
            p_curr = sign(p_curr + eps) * 1e-14;
        end
        p_next = (d(i) - x) - e(i-1)^2 / p_curr;
        if p_next < 0
            cnt = cnt + 1;
        end
        p_prev = p_curr;
        p_curr = p_next;
    end
end

function lam = bisect_kth_eig_local(d, e, k, gl, gu, tol)
    left = gl;
    right = gu;

    while (right - left) > tol * (1 + abs(left) + abs(right))
        mid = (left + right) / 2;
        cnt = sturm_count_local(d, e, mid);

        if cnt < k
            left = mid;
        else
            right = mid;
        end
    end

    lam = (left + right) / 2;
end

function v = inverse_iteration_tridiag_local(d, e, lambda, tol, maxit)
    n = length(d);
    v = randn(n, 1);
    v = v / norm(v);

    shift = lambda + 1e-8;

    for it = 1:maxit
        y = solve_tridiag_local(d - shift, e, e, v);
        ny = norm(y);
        if ny < eps
            break;
        end
        y = y / ny;

        if norm(y - v) < tol || norm(y + v) < tol
            v = y;
            break;
        end
        v = y;
    end
end

function x = solve_tridiag_local(a, b, c, rhs)
% 解三对角线性方程
% 主对角 a，次对角 b，上对角 c
    n = length(a);
    cp = zeros(n-1, 1);
    dp = zeros(n, 1);

    cp(1) = c(1) / a(1);
    dp(1) = rhs(1) / a(1);

    for i = 2:n-1
        denom = a(i) - b(i-1) * cp(i-1);
        cp(i) = c(i) / denom;
        dp(i) = (rhs(i) - b(i-1) * dp(i-1)) / denom;
    end

    dp(n) = (rhs(n) - b(n-1) * dp(n-1)) / (a(n) - b(n-1) * cp(n-1));

    x = zeros(n,1);
    x(n) = dp(n);
    for i = n-1:-1:1
        x(i) = dp(i) - cp(i) * x(i+1);
    end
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