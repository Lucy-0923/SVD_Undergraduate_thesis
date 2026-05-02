function [U, S, V] = jacobi_svd_custom(A, tol, max_sweeps)
%JACOBI_SVD_CUSTOM  自定义单边 Jacobi SVD
% 输入:
%   A          : m x n 实矩阵
%   tol        : 收敛阈值
%   max_sweeps : 最大 sweep 次数
% 输出:
%   U, S, V    : A ≈ U*S*V'

    if nargin < 2
        tol = 1e-10;
    end
    if nargin < 3
        max_sweeps = 100;
    end

    A = double(A);
    [m, n] = size(A);
    V = eye(n);
    B = A;

    for sweep = 1:max_sweeps
        changed = false;

        for p = 1:n-1
            for q = p+1:n
                bp = B(:, p);
                bq = B(:, q);

                alpha = bp' * bp;
                beta  = bq' * bq;
                gamma = bp' * bq;

                if alpha <= eps || beta <= eps
                    continue;
                end

                if abs(gamma) <= tol * sqrt(alpha * beta)
                    continue;
                end

                changed = true;

                zeta = (beta - alpha) / (2 * gamma);
                if zeta == 0
                    t = 1;
                else
                    t = sign(zeta) / (abs(zeta) + sqrt(1 + zeta^2));
                end

                c = 1 / sqrt(1 + t^2);
                s = c * t;

                % 保存旧列，避免覆盖
                Bp = B(:, p);
                Bq = B(:, q);
                Vp = V(:, p);
                Vq = V(:, q);

                B(:, p) = c * Bp - s * Bq;
                B(:, q) = s * Bp + c * Bq;

                V(:, p) = c * Vp - s * Vq;
                V(:, q) = s * Vp + c * Vq;
            end
        end

        if ~changed
            break;
        end
    end

    sigma = vecnorm(B, 2, 1)';
    [sigma, idx] = sort(sigma, 'descend');

    B = B(:, idx);
    V = V(:, idx);

    r = min(m, n);
    sigma = sigma(1:r);
    V = V(:, 1:r);
    B = B(:, 1:r);

    U = zeros(m, r);
    for i = 1:r
        if sigma(i) > 1e-12
            U(:, i) = B(:, i) / sigma(i);
        end
    end

    U = modified_gram_schmidt_local(U);
    S = diag(sigma);
end

%% ===== 局部函数 =====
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