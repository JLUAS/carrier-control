function res = BIR(u, y, na, nb, nk, pctTrain)
% BIR - Batch Identification by Regression
N = length(y);
idxTrain = 1:floor(pctTrain*N);
idxVal   = floor(pctTrain*N)+1:N;

Phi = buildPhi(u(idxTrain), y(idxTrain), na, nb, nk);
theta = Phi \ y(idxTrain(max(na, nb+nk-1)+1:end));

% Validación
Phi_val = buildPhi(u(idxVal), y(idxVal), na, nb, nk);
y_hat = Phi_val * theta;
y_val = y(idxVal(max(na, nb+nk-1)+1:end));

res = struct('method','BIR','theta',theta,'y_hat',y_hat,'y_val',y_val);
end
