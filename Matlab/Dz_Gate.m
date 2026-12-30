function [circ] = Dz_Gate(u,v,n,offset)
%DZ_GATE Construct the Dz gate used in semiseparable QBE.
%
%   C = DZ_GATE(u, v, n) builds the Dz quantum circuit for vectors u, v
%   of length N = 2^n. The circuit implements the diagonal component of
%   the semiseparable block-encoding using multi-controlled gates.
%
%   C = DZ_GATE(u, v, n, offset) allows specifying a qubit offset for
%   embedding the circuit into a larger quantum routine.
%
%   INPUTS:
%       u      - Vector of length N (normalized)
%       v      - Vector of length N (normalized)
%       n      - Number of qubits (log2(N))
%       offset - (Optional) Qubit index offset
%
%   OUTPUT:
%       circ - qclab.QCircuit object implementing the Dz gate
%
%   The entries of 1/u are scaled by mu = min(abs(u)), so that they are at
%   most 1 in modulus and the gates are unitary. The circuit encodes mu*Dz/2.
%

mu = min(abs(u));

if nargin == 3
    % Initialize circuit with n+3 qubits
    circ = qclab.QCircuit(n+3);

    % -------------------- Stage 1: Prepare control qubit --------------------
    circ.push_back(qclab.qgates.Hadamard(0)); % Create superposition on control
    circ.push_back(qclab.qgates.PauliX(0));   % Flip control qubit

    % -------------------- Stage 2: Apply Dv --------------------
    Dv = qclab.qgates.MCMatrixGate(0, 2:n+2, MakeUnitary(diag(v)), "U_Dv");
    circ.push_back(Dv);

    % Controlled SWAP to make the product of v*1/u
    circ.push_back(qclab.qgates.MCMatrixGate(0, [1,2], qclab.qgates.SWAP.matrix, "CSWAP"));

    % -------------------- Stage 3: Apply Du^-1 --------------------
    u_inv = mu./u;  % Inverse of u
    Du_inv = qclab.qgates.MCMatrixGate(0, 2:n+2, MakeUnitary(diag(u_inv)), "U_Du^-1");
    circ.push_back(Du_inv);

    % Restore control qubit
    circ.push_back(qclab.qgates.PauliX(0));

    % -------------------- Stage 4: Prepare shifted vectors --------------------
    u_shift = zeros(2^n,1);
    u_shift(2:end) = mu./u(1:end-1);   % Shifted inverse of u
    v_shift = zeros(2^n,1);
    v_shift(2:end) = v(1:end-1);       % Shifted v

    % Apply shifted Dv
    Dv = qclab.qgates.MCMatrixGate(0, 2:n+2, MakeUnitary(diag(v_shift)), "U_Dv");
    circ.push_back(Dv);

    % Controlled SWAP to make the product of the shifted vectors v*1/u
    circ.push_back(qclab.qgates.MCMatrixGate(0, [1,2], qclab.qgates.SWAP.matrix, "CSWAP"));

    % Apply shifted Du^-1
    u_inv = u_shift;
    Du_inv = qclab.qgates.MCMatrixGate(0, 2:n+2, MakeUnitary(diag(u_inv)), "U_Du^-1");
    circ.push_back(Du_inv);

    % -------------------- Stage 5: Extract difference --------------------
    circ.push_back(qclab.qgates.Hadamard(0));
    circ.push_back(qclab.qgates.PauliX(0));

else
    % Initialize circuit with specified offset
    circ = qclab.QCircuit(offset);
    offset = 2*n + 4;

    % -------------------- Stage 1: Prepare control qubit --------------------
    circ.push_back(qclab.qgates.Hadamard(0));
    circ.push_back(qclab.qgates.PauliX(0));

    % -------------------- Stage 2: Apply Dv --------------------
    Dv = qclab.qgates.MCMatrixGate(0, 2+offset:n+2+offset, MakeUnitary(diag(v)), "U Dv");
    circ.push_back(Dv);

    % Controlled SWAP to make the product of v*1/u
    circ.push_back(qclab.qgates.MCMatrixGate(0, [1+offset, 2+offset], qclab.qgates.SWAP.matrix, "CSWAP"));

    % -------------------- Stage 3: Apply Du^-1 --------------------
    u_inv = mu./u;
    Du_inv = qclab.qgates.MCMatrixGate(0, 2+offset:n+2+offset, MakeUnitary(diag(u_inv)), "U Du^-1");
    circ.push_back(Du_inv);

    circ.push_back(qclab.qgates.PauliX(0));

    % -------------------- Stage 4: Prepare shifted vectors --------------------
    u_shift = zeros(2^n,1);
    u_shift(2:end) = mu./u(1:end-1);
    v_shift = zeros(2^n,1);
    v_shift(2:end) = v(1:end-1);

    % Apply shifted Dv
    Dv = qclab.qgates.MCMatrixGate(0, 2+offset:n+2+offset, MakeUnitary(diag(v_shift)), "U Dv");
    circ.push_back(Dv);
    
    % Controlled SWAP to make the product of the shifted vectors v*1/u
    circ.push_back(qclab.qgates.MCMatrixGate(0, [1+offset, 2+offset], qclab.qgates.SWAP.matrix, "CSWAP"));

    % Apply shifted Du^-1
    u_inv = u_shift;
    Du_inv = qclab.qgates.MCMatrixGate(0, 2+offset:n+2+offset, MakeUnitary(diag(u_inv)), "U Du^-1");
    circ.push_back(Du_inv);

    % -------------------- Stage 5: Extract difference --------------------
    circ.push_back(qclab.qgates.Hadamard(0));
    circ.push_back(qclab.qgates.PauliX(0));
end

end
