# Carrier Climate Chamber Control

A MATLAB-based control systems project for identifying and controlling an unknown Carrier climate chamber plant using data-driven system identification and multiple controller design strategies.

This project models the chamber as a black-box dynamic system, identifies its behavior using ARX models, and compares PID, Dahlin, and Model Predictive Control (MPC) strategies for temperature reference tracking.

## Project Overview

The objective of this project was to design, validate, and compare control strategies for a temperature-based dynamic process with unknown internal behavior. The system was treated as a single-input, single-output plant where the setpoint temperature acts as the input and the measured chamber temperature acts as the output.

The workflow included:

- Loading experimental temperature data from `.xlsx` or `.txt` files
- Identifying discrete-time ARX models from input/output data
- Validating model quality using MSE, AIC, BIC, and R²
- Designing and testing PID, Dahlin, and adaptive MPC controllers
- Comparing controller performance using overshoot, rise time, steady-state error, MSE, and R²
- Building a MATLAB App Designer GUI to support file selection, model testing, and visualization

## Technical Scope

This repository includes MATLAB code for:

- ARX system identification
- Least-squares model estimation
- Model validation
- PID controller simulation
- Dahlin controller simulation
- Adaptive MPC experimentation
- MATLAB GUI workflow support

## Control Strategies Implemented

### ARX Model Identification

The plant was modeled as a discrete-time ARX system:

```text
y(k) + a1*y(k-1) + ... + an*y(k-na) =
b1*u(k-1) + ... + bn*u(k-nb)
```

The project used input/output data to estimate model coefficients and compare model orders. The selected low-order ARX model captured the dominant chamber dynamics with strong predictive performance.

### PID Controller

A discrete-time incremental PID controller was implemented to track temperature references:

```matlab
e(k) = r(k) - c(k);

de = e(k) - e(k-1);
dde = e(k) - 2*e(k-1) + e(k-2);

du(k) = Kp*de + Ki*T*e(k) + (Kd/T)*dde;
u(k) = u(k-1) + du(k);
```

The PID controller provided the best overall performance in the positive operating range, achieving zero steady-state error, zero overshoot, and the lowest MSE among the tested approaches.

### Dahlin Controller

A discrete-time Dahlin controller was implemented to shape the closed-loop response according to a desired first-order reference model. The controller was used to impose a predictable exponential response and compare its tracking behavior against PID and MPC.

The Dahlin approach achieved tight tracking and zero steady-state error, making it a strong alternative when the desired closed-loop time constant is clearly defined.

### Adaptive Model Predictive Controller

An adaptive MPC strategy was developed to account for different heating and cooling dynamics in the chamber. Separate ARX models were used for positive and negative behavior, with a sigmoid-based blending mechanism to transition between models depending on the reference direction.

The MPC implementation used:

- Prediction horizon: `Np = 90`
- Control horizon: `Nc = 15`
- Sampling time: `T = 1 min`
- Control effort weighting
- Setpoint filtering
- Actuator and rate constraints

The adaptive MPC showed stable behavior with low overshoot, but produced higher steady-state error than PID in the tested configuration.

## Repository Structure

```text
carrier-control/
│
├── README.md
├── appCarrier.mlapp
├── check_a_greater_than_b.m
├── lsm_arx_validate.m
└── untitled.m
```

## Main Files

| File | Description |
|---|---|
| `appCarrier.mlapp` | MATLAB App Designer GUI for file selection, model testing, and experiment workflow |
| `lsm_arx_validate.m` | ARX model estimation and validation workflow |
| `check_a_greater_than_b.m` | Utility function used for model/order comparison logic |
| `untitled.m` | MATLAB script containing experimental controller logic and simulations |

## Performance Summary

| Controller | Key Result |
|---|---|
| PID | Best overall tradeoff in the positive operating range; zero steady-state error, zero overshoot, and lowest MSE |
| Dahlin | Competitive tracking with zero steady-state error and strong reference-model behavior |
| Adaptive MPC | Low overshoot and smooth response, but higher steady-state error due to model mismatch |

## Technologies Used

- MATLAB
- MATLAB App Designer
- System Identification
- ARX Modeling
- PID Control
- Dahlin Control
- Model Predictive Control
- Data-driven control validation

## Skills Demonstrated

- Dynamic system identification
- Discrete-time control design
- Controller comparison and validation
- MATLAB simulation and visualization
- GUI development with MATLAB App Designer
- Performance analysis using MSE, R², overshoot, rise time, and steady-state error
- Team-based engineering project development

## My Contributions

This was a group project. My contributions included:

- Supporting the design and implementation of the control-system workflow
- Working on controller testing and comparison across PID, Dahlin, and MPC strategies
- Contributing to model validation and performance-metric analysis
- Helping document the system behavior, experimental results, and engineering conclusions
- Participating in the development of the MATLAB-based testing and visualization workflow

## Results

The project concluded that PID was the strongest immediate deployment candidate due to its accuracy, simplicity, fast response, and low error in the tested positive operating range. Dahlin control was also validated as a strong alternative when a desired closed-loop response is known. The adaptive MPC approach showed promise for handling asymmetric heating and cooling dynamics but requires better model quality and integral action to reduce steady-state error.

## Future Improvements

Potential improvements include:

- Refactoring scripts into clearer modular MATLAB functions
- Separating PID, Dahlin, and MPC controllers into independent files
- Adding example datasets or synthetic test data
- Improving the App Designer interface
- Adding screenshots of the GUI and controller response plots
- Adding a dedicated `docs/` folder with the final report and result figures
- Improving adaptive MPC performance with integral action or disturbance estimation

## Notes

This repository is intended as a technical portfolio project and academic reference. Some scripts may require local data files that are not included in the repository.

