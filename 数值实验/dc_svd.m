function [U, S, V] = dc_svd(A, leaf_size)
%DC_SVD  自定义分治 SVD
% 输入:
%   A         : m x n 实矩阵
%   leaf_size : 递归终止阈值，建议 32 / 48 / 64
% 输出:
%   U, S, V   : A ≈ U*S*V'

    if nargin < 2
        leaf_size = 64;
    end

    A = double(A);
    [m, n] = size(A);

    if n <= leaf_size || n == 1
        [U, S, V] = gk_svd(A);
        return;
    end

    % 1. 按列分块
    mid = floor(n / 2);
    A1 = A(:, 1:mid);
    A2 = A(:, mid+1:end);

    % 2. 递归求两块 SVD
    [U1, S1, V1] = dc_svd(A1, leaf_size);
    [U2, S2, V2] = dc_svd(A2, leaf_size);

    % 3. 合并中间矩阵
    C = [U1*S1, U2*S2];

    % 4. QR 压缩
    [Q, R] = qr(C, 0);

    % 5. 小规模矩阵 R 再做一次自定义 SVD
    [Uh, Sh, Vh] = gk_svd(R);

    % 6. 恢复 U, S
    U = Q * Uh;
    S = Sh;

    % 7. 恢复 V
    Vblk = blkdiag(V1, V2);
    V = Vblk * Vh;

    % 8. 按奇异值降序重排
    sing = diag(S);
    [sing_sorted, idx] = sort(sing, 'descend');
    S = diag(sing_sorted);
    U = U(:, idx);
    V = V(:, idx);

    % 9. 截断到经济型维度
    r = min(m, n);
    U = U(:, 1:r);
    S = S(1:r, 1:r);
    V = V(:, 1:r);
end