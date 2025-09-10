%% test_methods.m
% Prueba completa de BIR, AIR y RT usando AIK, BAY y RA

clc; clear; close all;

%% --- 1. Generar datos sintéticos ---
N = 200;               
u = randn(N,1);        
y = zeros(N,1);        
% Sistema ARX simulado: y[n] = 0.5*y[n-1] - 0.2*y[n-2] + 0.8*u[n-1] + ruido
for k = 3:N
    y(k) = 0.5*y(k-1) - 0.2*y(k-2) + 0.8*u(k-1) + 0.05*randn();
end

%% --- 2. Parámetros del modelo ---
na = 2; nb = 1; nk = 1;      
pctTrain = 0.7;              
lambda = 0.98;               

%% --- 3. Ejecutar métodos de identificación ---
resBIR = BIR(u, y, na, nb, nk, pctTrain);
resAIR = AIR(u, y, na, nb, nk, pctTrain);
resRT  = RT(u, y, na, nb, nk, pctTrain, lambda);

%% --- 4. Evaluación con AIK, BAY y RA ---
% BIR
resBIR.AIK = AIK(resBIR.y_val, resBIR.y_hat, length(resBIR.theta));
resBIR.BAY = BAY(resBIR.y_val, resBIR.y_hat, length(resBIR.theta));
resBIR.RA  = RA(resBIR.y_val, resBIR.y_hat);

% AIR
resAIR.AIK = AIK(resAIR.y_val, resAIR.y_hat, length(resAIR.theta));
resAIR.BAY = BAY(resAIR.y_val, resAIR.y_hat, length(resAIR.theta));
resAIR.RA  = RA(resAIR.y_val, resAIR.y_hat);

% RT
resRT.AIK = AIK(resRT.y_val, resRT.y_hat, length(resRT.theta));
resRT.BAY = BAY(resRT.y_val, resRT.y_hat, length(resRT.theta));
resRT.RA  = RA(resRT.y_val, resRT.y_hat);

%% --- 5. Tabla comparativa ---
results = [resBIR, resAIR, resRT];
T = struct2table(results);

% Marcar mejor modelo según AIK
[~, idxBest] = min([results.AIK]);
T.Best = repmat("",height(T),1);
T.Best(idxBest) = "⭐";

disp(T);

%% --- 6. Graficar salidas reales vs estimadas ---
figure;
subplot(3,1,1);
plot(resBIR.y_val,'k','LineWidth',1.5); hold on;
plot(resBIR.y_hat,'r--','LineWidth',1.2);
title('BIR: Real vs Estimada'); legend('Real','Estimada'); grid on;

subplot(3,1,2);
plot(resAIR.y_val,'k','LineWidth',1.5); hold on;
plot(resAIR.y_hat,'b--','LineWidth',1.2);
title('AIR: Real vs Estimada'); legend('Real','Estimada'); grid on;

subplot(3,1,3);
plot(resRT.y_val,'k','LineWidth',1.5); hold on;
plot(resRT.y_hat,'g--','LineWidth',1.2);
title('RT: Real vs Estimada'); legend('Real','Estimada'); grid on;

%% --- 7. Graficar residuales ---
figure;
subplot(3,1,1);
plot(resBIR.RA,'r'); title('BIR Residuales'); grid on;
subplot(3,1,2);
plot(resAIR.RA,'b'); title('AIR Residuales'); grid on;
subplot(3,1,3);
plot(resRT.RA,'g'); title('RT Residuales'); grid on;

%% --- 8. Explicación ---
fprintf('\nExplicación de cálculos:\n');
fprintf('y_hat: salida estimada por cada método.\n');
fprintf('AIK: Akaike Information Criterion\n');
fprintf('BAY: Bayesian Information Criterion\n');
fprintf('RA: Residual Analysis (y_val - y_hat)\n');
fprintf('Best: modelo seleccionado según AIK más bajo y RA adecuada.\n');
