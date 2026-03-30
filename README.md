# Gaussian Curve Fitting using Gauss-Newton Method

## Overview
This project demonstrates how to fit a Gaussian curve to noisy data using the **Gauss-Newton optimization method**. The implementation is done in **Scilab**.

## Objective
- Generate a Gaussian function
- Add random noise to simulate real-world data
- Estimate the parameters (mean and standard deviation) using Gauss-Newton method
- Compare fitted curve with noisy data

## Gaussian Model
The Gaussian function used is:

f(a) = A * exp( - (a - μ)² / (2σ²) )

Where:
- A = Amplitude
- μ = Mean
- σ = Standard deviation

## Methodology
1. Generate ideal Gaussian data
2. Add normally distributed noise
3. Provide initial guesses for μ and σ
4. Iteratively update parameters using:

   Δ = (ZᵀZ)⁻¹ Zᵀ r

5. Update parameters:
   - μ = μ + Δ₁
   - σ = σ + Δ₂

## Code Structure
- **Gaussian generation**
- **Noise addition**
- **Initial parameter guess**
- **Gauss-Newton iteration loop**
- **Plotting results**

## Requirements
- Scilab

## Output
- Noisy data points (black circles)
- Fitted Gaussian curve (green line)

## How to Run
1. Open Scilab
2. Copy and paste the code
3. Run the script
4. Observe the plotted results

## Results
The Gauss-Newton method successfully converges to values close to the original parameters, demonstrating effective curve fitting.

## Notes
- Convergence depends on initial guesses
- Too much noise may affect accuracy
- Increasing iterations can improve results

## Author
Vardan
