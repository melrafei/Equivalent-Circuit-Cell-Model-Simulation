# Equivalent Circuit Cell Model Simulation (Octave)

This repository contains my working notebook and supporting Octave scripts for **Course 2 of 5 — "Equivalent Circuit Cell Model Simulation"** in Coursera's [Algorithms for Battery Management Systems](https://www.coursera.org/specializations/algorithms-for-battery-management-systems) specialization (University of Colorado Boulder).

The goal of this project is to build up, step by step, the equivalent-circuit modeling techniques used to simulate and characterize lithium-ion cell behavior — from basic SOC bookkeeping all the way to dynamic Thevenin/Randles models fit to real test data.

> **Note:** This is an active learning project, not a finished package. Code, notes, and structure are still evolving as I work through the course material.

## Contents

- [`Equivalent-Circuit-Cell-Model-Simulation.ipynb`](Equivalent-Circuit-Cell-Model-Simulation.ipynb) — main notebook (Octave kernel) with worked examples, plots, and notes
- [`Battery_Modeling/`](Battery_Modeling) — supporting `.m` scripts and `.mat` data files used by the notebook

## Notebook topics covered

**Octave/MATLAB basics**
Graphics and plotting, `fminbnd`, matrix operations, eigenvalues, simple function definitions.

**Battery modeling fundamentals**
Simplest battery model, state of charge (SOC), coulombic charge, coulombic efficiency, depth of discharge (DOD), open-circuit voltage (OCV) vs. SOC and temperature.

**Equivalent-circuit battery models**
Rint model, voltage polarization, dynamic response, Thevenin model, Randles circuit.

**Mathematical modeling**
Solving differential equations, discrete-time equations, RC parameter estimation, state-equation style modeling.

**Data-driven battery analysis**
Test equipment and procedures, test scripts, current dithering, computing coulombic efficiency (η) and capacity (Q), SOC/OCV estimation, hysteresis effects.

**Temperature and OCV modeling**
Temperature dependence, OCV relationship modeling, dynamic testing, parameter fitting, model validation.

## Octave models and data files (`Battery_Modeling/`)

### Main model/data files
| File | Description |
|---|---|
| `P14model-ocv.mat` | OCV model data used in later dynamic-modeling sections |
| `E2model.mat` | E2 cell model file |
| `E2_OCV_P25.mat` | OCV test data at 25 °C |
| `E2_DYN_P25.mat` | Dynamic test data at 25 °C |

### Supporting Octave scripts
| Script | Purpose |
|---|---|
| `OctaveCodeTesting.m` | General Octave syntax/feature testing |
| `OCVfromSOCtemp.m` | Computes OCV as a function of SOC and temperature |
| `OCV_Test.m` | Drives an OCV test procedure |
| `processOCV.m` | Processes raw OCV test data into model parameters |
| `runProcessOCV.m` | Script wrapper to run `processOCV.m` |
| `processDynamic.m` | Processes dynamic test data, fits RC/Thevenin parameters |
| `runProcessDynamic.m` | Script wrapper to run `processDynamic.m` |
| `setupDynData.m` | Prepares/organizes dynamic test data for processing |

### OCV temperature data files
OCV test data for the P14 cell at temperatures from −5 °C to +45 °C:

`P14_OCV_N05.mat`, `P14_OCV_N15.mat`, `P14_OCV_N25.mat`, `P14_OCV_P05.mat`, `P14_OCV_P15.mat`, `P14_OCV_P25.mat`, `P14_OCV_P35.mat`, `P14_OCV_P45.mat`

(`N` = negative temperature, `P` = positive temperature, in °C — e.g. `N05` = −5 °C, `P25` = +25 °C)

## Requirements

- [GNU Octave](https://octave.org/) (developed/tested with Octave's Jupyter kernel)
- Jupyter Notebook or JupyterLab with the [Octave kernel](https://github.com/Calysto/octave_kernel) installed

```bash
pip install octave_kernel
python -m octave_kernel install
```

## Usage

1. Clone the repository:
   ```bash
   git clone https://github.com/melrafei/Equivalent-Circuit-Cell-Model-Simulation.git
   cd Equivalent-Circuit-Cell-Model-Simulation
   ```
2. Launch Jupyter and open `Equivalent-Circuit-Cell-Model-Simulation.ipynb`.
3. Make sure Octave's working directory/path includes `Battery_Modeling/` so the `.m` scripts and `.mat` files load correctly.

> **Known issue:** some cells in the notebook still reference absolute Windows file paths from my local machine when loading `.mat` files. If you're running this elsewhere, update those paths to point at the corresponding files in `Battery_Modeling/`.

## Background / course reference

This work follows Dr. Gregory Plett's *Equivalent Circuit Cell Model Simulation* course, part of the [Algorithms for Battery Management Systems specialization](https://www.coursera.org/specializations/algorithms-for-battery-management-systems). Test data and model structures (E2, P14) originate from the course's accompanying battery cell datasets.

## Status / roadmap

- [x] Octave/MATLAB fundamentals
- [x] Simple battery model and SOC tracking
- [x] Rint and Thevenin equivalent-circuit models
- [x] OCV vs. SOC/temperature characterization
- [ ] Full dynamic (Randles) model parameter fitting and validation
- [ ] Clean up hardcoded/absolute file paths
- [ ] Move on to Course 3 of the specialization
