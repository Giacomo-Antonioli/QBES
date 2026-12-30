function [M] = MakeUnitary(A)
%MAKEUNITARY Construct a unitary dilation of a square matrix.
%
%   M = MAKEUNITARY(A) returns a (2N x 2N) unitary matrix M that embeds
%   the given N x N matrix A (which may be nonunitary) into a larger
%   unitary operator. The construction is based on the standard block
%   embedding:
%
%       M = [ A                     sqrt(I - A'*A);
%             sqrt(I - A'*A)        -A          ]
%
%
%   Input:
%       A - Square matrix of size N x N, with ||A||_2<=1.
%
%   Output:
%       M - Unitary matrix of size (2N x 2N).
%
%   Reference:
%       -Camps, Daan, et al. 
%        "Explicit quantum circuits for block encodings of certain sparse matrices." 
%         SIAM Journal on Matrix Analysis and Applications 45.1 (2024): 801-827.
%

N = size(A, 1);
C = eye(N) - A' * A;
if isdiag(C)
    C = sqrt(C);     % also when an entry of A is 1 (sqrtm warns that C is singular)
else
    C = sqrtm(C);
end
M = [A, C; C, -A];
end
