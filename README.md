# Quantum block encoding for semiseparable matrices (QBES)

[![MATLAB](https://img.shields.io/badge/MATLAB-2024b-blue.svg)](https://www.mathworks.com/products/matlab.html)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![QCLAB](https://img.shields.io/badge/QCLAB-Toolbox-orange.svg)](https://github.com/QuantumComputingLab/qclab)

A **MATLAB implementation** of quantum block-encoding constructions for **semiseparable matrices**, developed by Giacomo Antonioli, Paola Boito, Gianna Maria Del Corso, and Margherita Porcelli. The quantum circuits are constructed and visualized using the **QCLAB toolbox**.

---

## Features

* Efficient **block-encoding** construction for semiseparable matrices.
* QCLAB-compatible circuit objects for visualization and inspection.
* Minimal end-to-end example demonstrating usage.

---

## Installation

| Step                         | Command                                                                |
| ---------------------------- | -----------------------------------------------------------------------|
| 1. Clone the repository      | `git clone https://github.com/Giacomo-Antonioli/qbe-semiseparable.git` |
| 2. Change directory          | `cd qbe-semiseparable`                                                 |
| 3. Add MATLAB folder to path | `addpath(genpath(fullfile(pwd,'Matlab')))`                             |
| 4. Install QCLAB             | [QCLAB Toolbox](https://github.com/QuantumComputingLab/qclab)          |

---

## Usage Example

```matlab
cd Matlab
run('run.m')
```

This script:

* Generates a random semiseparable matrix from vectors `u` and `v`.
* Constructs the block-encoding quantum circuit.
* Visualizes the circuit using QCLAB.

---

## File Structure

```
qbe-semiseparable/
├── Matlab/                  % MATLAB source code and example
│   ├── QBE_SEMISEP.m
│   ├── Dz_Gate.m
│   ├── L_gate.m
│   ├── MakeUnitary.m
│   └── run.m                % Example script
└── README.md
```

---

## References

* Antonioli G., Boito P., Del Corso G.M., Porcelli M., *Quantum block encoding for semiseparable matrices*, 2025.
* QCLAB Toolbox: [https://github.com/QuantumComputingLab/qclab](https://github.com/QuantumComputingLab/qclab)

---

## License

This project is licensed under the **MIT License**. See the `LICENSE` file for details.
