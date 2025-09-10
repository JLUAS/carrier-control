function bay = BAY(y_val, y_hat, numParams)
N = length(y_val);
e = y_val - y_hat;
MSE = mean(e.^2);
bay = numParams*log(N) + N*log(MSE);
end
