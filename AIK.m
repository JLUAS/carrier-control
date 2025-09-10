function aik = AIK(y_val, y_hat, numParams)
N = length(y_val);
e = y_val - y_hat;
MSE = mean(e.^2);
aik = 2*numParams + N*log(MSE);
end
