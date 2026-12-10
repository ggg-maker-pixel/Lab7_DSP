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

function c = circular_direct(a, b)
    a = matrix(a, 1, -1);
    b = matrix(b, 1, -1);
    N = length(a);
    if N == 0 | length(b) <> N then
        error("Inputs must have the same nonzero length.");
    end
    c = zeros(1, N);
    for n = 0:N-1
        for m = 0:N-1
            r = pmodulo(n-m, N);
            c(n+1) = c(n+1) + a(m+1)*b(r+1);
        end
    end
endfunction

mprintf("\nEXERCISE 4\n");
g4 = [1 2 1 -1];
h4 = [0 1/3 -1/3 1/3];
y4 = circular_direct(g4, h4);
disp(y4, "Circular convolution:");
check_close("Exercise 4", y4, [0 1 0 0]);


