function [C] = L_gate(n, offset)
%L_GATE Construct the quantum circuit encoding of the lower triangular Toeplitz matrix L.
%
%   C = L_GATE(N) builds the quantum circuit implementing the block
%   encoding of the N×N lower-triangular Toeplitz matrix L. The
%   construction uses controlled left-shift operations derived from
%   the downshift operator Z_N and its powers.
%
%   C = L_GATE(N, OFFSET) specifies an additional qubit index offset,
%   allowing this circuit to be embedded within larger quantum
%   routines or composed with other subcircuits.
%
%   The L-gate circuit consists of three stages:
%       1. A layer of Hadamard gates acting on the first n qubits,
%          generating uniform superpositions corresponding to the
%          normalized input vector [1/N, …, 1/N, 0, …, 0]^T.
%       2. A sequence of controlled left-shift operations that apply
%          powers of Z_{2N} to cyclically shift the state amplitudes.
%       3. A final layer of Hadamard gates restoring the computational basis.
%
%
%   Input:
%       n       - Number of qubits per register (defines N = 2^n).
%       offset  - (Optional) Starting qubit index for embedding.
%
%   Output:
%       C       - qclab.QCircuit object representing the full L-gate.
%
%   Reference:
%       - QCLAB toolbox: https://github.com/QuantumComputingLab/qclab
%

if nargin == 1
    C = qclab.QCircuit(2 * n + 1);
elseif nargin == 2
    C = qclab.QCircuit(2 * n + 1, offset);
end

% Apply Hadamard gates on the first n qubits
for i = 0:n-1
    C.push_back(qclab.qgates.Hadamard(i));
end

% Apply the sequence of left-shift operations
for i = 1:n
    C.push_back(leftshift(2 * n + 1, n:2*n - i + 1, n - i));
end

% Apply final layer of Hadamard gates
for i = 0:n-1
    C.push_back(qclab.qgates.Hadamard(i));
end
end
