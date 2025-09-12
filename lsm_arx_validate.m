%   results = lsm_arx_validate(y, u, na, nb, splitRatio)
%   Inputs:
%       y : output vectors
%       u : input vectors
%       na: number of coefficients 'a' (passed by y)
%       nb: number of coefficients 'b' (passes of u)
%       splitRatio: percentage of data for training
%   Outputs (struct):
%       .theta     :estimated parameters [a1 ... ana b1 ... bnb]'
%       .yhat      : estimated output in validation
%       .resid     : residuals in validation
%       .AIC, .BIC : validation criteria\
%       .MSE       : mean square error

function results = lsm_arx_validate(y, u, na, nb, splitRatio)

    N = length(y);
    Ntrain = floor(N*splitRatio);
    
    Y = [];
    Phi = [];
    for k = max(na,nb)+1:Ntrain
        phi_k = [-y(k-1:-1:k-na), u(k-1:-1:k-nb)];
        Phi   = [Phi; phi_k];
        Y     = [Y; y(k)];
    end
    
% Least Squares Estimate
    theta = (Phi' * Phi) \ (Phi' * Y);
    
    Yv = [];
    Phiv = [];
    for k = max(na,nb)+1:N
        phi_k = [-y(k-1:-1:k-na), u(k-1:-1:k-nb)];
        Phiv  = [Phiv; phi_k];
        Yv    = [Yv; y(k)];
    end
    
    yhat = Phiv * theta;
    resid = Yv - yhat;
    MSE = mean(resid.^2);
    
    Nv = length(Yv);
    p = length(theta);
    sigma2 = var(resid);
    AIC = log(sigma2) + (2*p)/Nv;
    BIC = log(sigma2) + (p*log(Nv))/Nv;
    
    % Results
    results.theta = theta;
    results.yhat  = yhat;
    results.resid = resid;
    results.MSE   = MSE;
    results.AIC   = AIC;
    results.BIC   = BIC;
    
    % Graphs
    figure;
    subplot(2,1,1);
    plot(Yv,'b'); hold on; plot(yhat,'r--');
    title('Validación: y real vs y estimado');
    legend('Real','Estimado');
    grid on;
    
    subplot(2,1,2);
    stem(resid);
    title('Residuales');
    grid on;

end