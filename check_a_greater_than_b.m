%   Usage:
%       isValid = check_a_greater_than_b(a_coeffs, b_coeffs)
%
%   Inputs:
%       a_coeffs : vector of AR (a) coefficients
%       b_coeffs : vector of X (b) coefficients
%
%   Output:
%       isValid : logical true/false

function isValid = check_a_greater_than_b(a_coeffs, b_coeffs)

    if nargin < 2
        error('Two input vectors (a_coeffs and b_coeffs) are required.');
    end

    na = length(a_coeffs);
    nb = length(b_coeffs);

    if na > nb
        isValid = true;
        fprintf('Valid: na = %d > nb = %d.\\n', na, nb);
    else
        isValid = false;
        fprintf('Invalid: na = %d is NOT greater than nb = %d.\\n', na, nb);
    end
end