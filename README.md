# MATLAB Script Development for EV Motor Efficiency Plots

**Internship Project – 1**  
**Author:** Suhas S.H.

This repository contains a MATLAB script that calculates a simplified EV motor
power model and plots **motor efficiency vs. speed** and **torque vs. speed**.

## Repository contents

```text
ev-motor-efficiency-github/
├── README.md
├── .gitignore
├── report/
│   └── project_report.pdf
├── src/
│   └── ev_motor_efficiency.m
├── images/
│   ├── input_set_1.png
│   ├── input_set_2.png
│   ├── input_set_3.png
│   └── input_set_4.png
└── results/
    ├── input_set_1.csv
    ├── input_set_2.csv
    ├── input_set_3.csv
    └── input_set_4.csv
```

## Requirements

- MATLAB (basic MATLAB functions only; no additional toolbox is required).
- The script uses `input`, `linspace`, arithmetic operations, `plot`, `subplot`,
  and `exportgraphics`.

## How to run

1. Download or clone this repository.
2. Open MATLAB.
3. Set MATLAB's Current Folder to the repository.
4. Open `src/ev_motor_efficiency.m`.
5. Press **Run**.
6. Enter voltage (V), current (A), initial speed (RPM), and final speed (RPM)
   when prompted.
7. The Command Window displays input power, estimated resistive losses, output
   power, and calculated efficiency. A figure displays the two plots.
8. The script saves `ev_motor_performance.png` in MATLAB's current folder.

Example inputs for Input Set 1:

```text
Voltage:       400
Current:       100
Initial speed: 1000
Final speed:   5000
```

## Mathematical model

The calculations follow the simplified model described in the project report:

| Quantity | Formula | Unit |
|---|---|---|
| Electrical input power | `P_in = V × I` | W |
| Resistive loss | `P_loss = I² × R` | W |
| Estimated output power | `P_out = P_in − P_loss` | W |
| Angular velocity | `ω = 2πN / 60` | rad/s |
| Torque | `T = P_out / ω` | N·m |
| Efficiency | `η = (P_out / P_in) × 100` | % |

The assumed winding resistance is `R = 0.001 Ω`, matching the report.

## Sample input sets

| Set | Voltage | Current | Speed range | Assumed R |
|---|---:|---:|---:|---:|
| 1 | 400 V | 100 A | 1000–5000 RPM | 0.001 Ω |
| 2 | 350 V | 100 A | 1000–5000 RPM | 0.001 Ω |
| 3 | 400 V | 80 A | 1000–5000 RPM | 0.001 Ω |
| 4 | 450 V | 120 A | 1500–6000 RPM | 0.001 Ω |

## Sample plots

The images in `images/` are **plots generated from the equations and sample
values in the report**. They are not screenshots captured from MATLAB.

### Input Set 1
![Input Set 1](images/input_set_1.png)

### Input Set 2
![Input Set 2](images/input_set_2.png)

### Input Set 3
![Input Set 3](images/input_set_3.png)

### Input Set 4
![Input Set 4](images/input_set_4.png)

## Important limitations

This script is an educational, simplified calculation. For a given input set,
`P_in`, `P_loss`, and `P_out` are constant, so the calculated efficiency is
constant at every speed. Since `T = P_out / ω`, torque decreases as speed
increases. These behaviours are expected from this model and should not be
interpreted as a real motor efficiency map.

A real EV motor model needs measured or manufacturer motor data and should
account for speed- and torque-dependent losses, inverter losses, temperature,
magnetic losses, mechanical losses, and operating limits. The assumed
`0.001 Ω` resistance is not a measured motor parameter.

## Original report

The original internship report PDF is included in `report/project_report.pdf`.

## Suggested GitHub repository description

MATLAB script for simplified EV motor performance calculations with efficiency-
speed and torque-speed plots, sample datasets, and project documentation.
