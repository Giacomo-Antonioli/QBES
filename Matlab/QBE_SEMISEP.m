function [tot, circ, alpha, beta] = QBE_SEMISEP(u, v)
%QBE_SEMISEP Builds a quantum circuit implementing the semiseparable QBE.
%
%   [tot, circ, alpha, beta] = QBE_SEMISEP(u, v) constructs a quantum
%   circuit that block-encodes the semiseparable matrix
%
%       S = tril(u*v') + triu(v*u', 1)
%
%   using the Du, Dz, and L-gate components.
%
%   INPUTS:
%       u - Vector of length N (not normalized).
%       v - Vector of length N (not normalized).
%
%   OUTPUTS:
%       tot   - Total number of qubits used in the circuit.
%       circ  - qclab.QCircuit object implementing the block-encoding.
%       alpha - Product of norms of u and v.
%       beta  - Scaling factor (2*N^2/min(abs(u/norm(u)))).
%

N = length(u);
n = log2(N);

% Ensure length is a power of 2
if 2^n ~= N
    error('Length of u must be a power of 2');
end

% Normalize input vectors
u_norm = u / norm(u);
v_norm = v / norm(v);

% Total qubits
tot = 3*n + 7;

% Scaling factors
alpha = norm(u) * norm(v);
beta  = 2 * N^2 / min(abs(u_norm));   % 1/u is scaled by min(abs(u_norm)) in Dz_Gate

% Initialize circuit
circ = qclab.QCircuit(tot);

% -------------------- Du gate --------------------
Du = diag(u_norm);
Du_gate = qclab.qgates.MatrixGate(tot-(n+1):tot-1, MakeUnitary(Du));
circ.push_back(Du_gate);

% First product
circ.push_back(qclab.qgates.SWAP(tot-(n+1), tot-(n+2+n)));

% -------------------- L gate (first layer) --------------------
circ.push_back(L_gate(n, tot-(n+1+n)).ctranspose);

% Second product
for i = 0:n
    circ.push_back(qclab.qgates.SWAP(tot-(2*n+1)+i, tot-(3*n)+i-3));
end

% -------------------- Dz gate --------------------
z = v_norm ./ u_norm;
zshift = zeros(N,1);
zshift(2:end) = z(1:end-1);
Dz = diag(z - zshift);

Dz_gate_obj = Dz_Gate(u_norm, v_norm, n, tot);
circ.push_back(Dz_gate_obj);

% Third product
circ.push_back(qclab.qgates.SWAP(tot-(n+2), tot-(n+1+n+1+n+1+2)));
circ.push_back(qclab.qgates.SWAP(tot-(n+1), tot-(n+1+n+1+n+1+1)));

% -------------------- L gate (second layer) --------------------
circ.push_back(L_gate(n, tot-(n+1+n)));

% Final Product
circ.push_back(qclab.qgates.SWAP(tot-(n+1), 1));

% -------------------- Final Du gate --------------------
Du_gate_final = qclab.qgates.MatrixGate(tot-(n+1):tot-1, MakeUnitary(Du));
circ.push_back(Du_gate_final);

end
