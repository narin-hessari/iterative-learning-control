# Iterative Learning Control of a Two-Mass System

I modeled two carts coupled by a spring and compared PID and iterative learning control (ILC) in simulation and on course hardware. The goal was to position the second cart while rejecting disturbances.

![Two-mass system](figures/two_mass_system.png)

## Approach

1. Derive the state-space model and tune its parameters against measured responses.
2. Design a PID baseline and test it with disturbances and near the natural frequency.
3. Test pure ILC, which learns from the error of the previous cycle.
4. Combine ILC with PID in plug-in and cascade structures.

![Plug-in ILC structure](figures/plugin_block.png)

## Hardware results

| Plug-in ILC with disturbance | Cascade ILC with disturbance |
|---|---|
| ![plugin](figures/hardware_plugin_disturbance.png) | ![cascade](figures/hardware_cascade_disturbance.png) |

- **Pure ILC** went unstable on the hardware despite working in simulation, because it was sensitive to noise and unmodelled dynamics.
- **Plug-in and cascade ILC** both tracked the reference. Plug-in converged faster and recovered better from disturbances.

## Contents

- `analysis.m`: system model, stability checks and plots
- `simulink/`: PID, plug-in ILC and cascade ILC simulation models (MATLAB R2024b)
- `data/`: recorded hardware runs

## Run

Use MATLAB R2024b with Control System Toolbox for the analysis and Simulink for the models. From the repository root:

```matlab
addpath('data')
edit analysis.m
```

Run **Continuous system**, **Discrete system**, and **Bode plot** in order. The three **Hardware** sections can be run with the recordings in [data/](data/).

Run the matching Simulink model before each simulation plot section so the expected workspace variables exist. The standalone pure-ILC simulation model and the impulse recordings for **Comparison plots** are external to this snapshot.

## Credits

Individual university coursework, University of Alberta, 2024. The project used the course laboratory setup.
