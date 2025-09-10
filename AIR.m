function res = AIR(u, y, na, nb, nk, pctTrain)
% AIR - Adaptive/Recursive Identification
N = length(y);
idxTrain = 1:floor(pctTrain*N);
idxVal   = floor(pctTrain*N)+1:N;

Phi = buildPhi(u(idxTrain), y(idxTrain), na, nb, nk);
[Nrows, Ncols] = size(Phi);

theta = zeros(Ncols,1);
P = 1e4*eye(Ncols);

for k=1:Nrows
    phi_k = Phi(k,:)';
    y_k = y(idxTrain(max(na,nb+nk-1)+k));
    K = P*phi_k/(1 + phi_k'*P*phi_k);
    theta = theta + K*(y_k - phi_k'*theta);
    P = P - K*phi_k'*P;
end

Phi_val = buildPhi(u(idxVal), y(idxVal), na, nb, nk);
y_hat = Phi_val * theta;
y_val = y(idxVal(max(na, nb+nk-1)+1:end));

res = struct('method','AIR','theta',theta,'y_hat',y_hat,'y_val',y_val);
end
