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

mprintf("\nEXERCISE 1\n");
X1a = fft([20 5], -1);
X1b = fft([3 2 5 1], -1);
disp(X1a, "X, part a:");
disp(X1b, "X, part b:");
check_close("Exercise 1a", X1a, [25 15]);
check_close("Exercise 1b", X1b, [11 -2-%i 5 -2+%i]);

