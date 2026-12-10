clear;
clc;

function check_close(label, actual, expected)
    if length(actual) <> length(expected) then
        error(label + ": length mismatch");
    end
    err = max(abs(matrix(actual,1,-1)-matrix(expected,1,-1)));
    tol = 1d-10*max([1 max(abs(expected))]);
    mprintf("%s: max error = %.3e, tolerance = %.3e\n", label, err, tol);
    if err > tol then
        error(label + ": FAILED");
    end
endfunction

mprintf("\nEXERCISE 2\n");
N = 9;
X2 = zeros(1, N);
keven = [0 2 4 6 8];
X2(keven+1) = [3.1 2.5+4.6*%i -1.7+5.2*%i 9.3+6.3*%i 5.5-8*%i];
for k = [1 3 5 7]
    X2(k+1) = conj(X2(N-k+1));
end
disp(X2, "Full DFT:");
x2 = fft(X2, 1);
check_close("Exercise 2: imaginary part of x", imag(x2), zeros(1,N));

