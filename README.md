# ARX System Identification & Evaluation in MATLAB (only the main libraries that we defined and will use for the development of this project )
This project implements system identification methods for ARX models and evaluation metrics to compare their performance. It is fully implemented in MATLAB and designed to be reusable for any dataset.

Introduction:
The goal of this project is to estimate ARX model parameters using three identification methods: BIR (Batch Identification by Regression), AIR (Adaptive/Recursive Identification), and RT (Recursive Tracking with forgetting factor). Once the models are estimated, the following evaluation metrics are used to compare them: AIK (Akaike Information Criterion), BAY (Bayesian Information Criterion), and RA (Residual Analysis). The implementation allows for multiple experiments, automatic calculation of evaluation metrics, and visualization of results.

Project Structure:
- buildPhi.m       : Constructs regressor matrix for ARX
- BIR.m            : Batch identification method
- AIR.m            : Adaptive/Recursive identification
- RT.m             : Recursive Tracking method
- AIK.m            : Akaike Information Criterion
- BAY.m            : Bayesian Information Criterion
- RA.m             : Residual Analysis
- test_methods.m   : Main script to run identification and evaluation
- README.md        : Project documentation

Identification Methods:
- BIR: Uses all training data at once to compute ARX parameters via least squares. Outputs: theta, y_hat, y_val.
- AIR: Updates model parameters step by step using Recursive Least Squares. Adapts to time-varying systems.
- RT: Similar to AIR but includes a forgetting factor lambda. Useful for systems whose behavior changes over time.

Evaluation Metrics:
- AIK (Akaike Information Criterion): AIK = 2*numParams + N*log(MSE). Lower values indicate better balance between fit and model complexity.
- BAY (Bayesian Information Criterion): BAY = numParams*log(N) + N*log(MSE). Penalizes model complexity more strongly than AIK.
- RA (Residual Analysis): RA = y_val - y_hat. Checks whether residuals resemble white noise, indicating a good model fit.

Test Script:
The test_methods.m script performs the following steps: 1) Generates synthetic ARX system data. 2) Runs BIR, AIR, and RT to estimate model parameters. 3) Evaluates models using AIK, BAY, and RA. 4) Displays a comparison table and marks the best model according to AIK. 5) Plots real vs estimated outputs and residuals. 6) Provides explanation of calculated metrics.

Usage:
1. Open MATLAB and set the project folder as the current directory.
2. Run test_methods.m.
3. Observe the table of results in the console and the graphs showing predicted vs actual outputs and residuals.
4. Optional: Replace the synthetic data with your own dataset.

Results Interpretation:
- y_hat : Estimated output by the model
- AIK   : Akaike Information Criterion (lower = better)
- BAY   : Bayesian Information Criterion (lower = better)
- RA    : Residuals (should resemble white noise)
- Best  : Selected model according to lowest AIK

Goal: Compare each model to get the best approximation and get to know in wich cases is better
