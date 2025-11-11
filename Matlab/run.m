%% Example: Quantum Block Encoding of a Semiseparable Matrix
% This example demonstrates the QBE_SEMISEP method for constructing
% a quantum block-encoded representation of a semiseparable matrix.

clear; clc; close all;

%% Parameters
n = 4;                 % Number of qubits
N = 2^n;               % Matrix dimension

%% Construct random semiseparable generators for the matrix S
u = rand(N, 1);
v = rand(N, 1);

% Construct the semiseparable matrix for comparison
S = tril(u * v') + triu(v * u', 1);

%% Apply Quantum Block Encoding (QBE) starting from unnormalized the generators
[tot, circ, alpha, beta] = QBE_SEMISEP(u, v);

% Generate computational basis bitstrings (e.g., 000, 001, ..., 111)
configs = generate_bit_strings(tot, n);

%% Build the QBE matrix column by column
QBE_mat = zeros(N, N);

for k = 1:N
   
    bitstring = num2str(configs(k, :));
    bitstring = bitstring(~isspace(bitstring));

    % Simulate the circuit for the given input bitstring
    sim = circ.simulate(bitstring);
    vec = sim.states;

    % Ensure correct vector length
    if numel(vec) < N
        vec = [vec; zeros(N - numel(vec), 1)];
    else
        vec = vec(1:N);
    end

    % Assign column (scaled by encoding factors)
    QBE_mat(:, k) = vec * alpha * beta;
end

%% Compare with the original semiseparable matrix
disp('‖S - QBE_mat‖ = ');
disp(norm(S - QBE_mat));

%% End of example
