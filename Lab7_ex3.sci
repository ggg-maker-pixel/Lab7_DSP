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

mprintf("\nEXERCISE 3\n");
X3 = [5 6 1 2 9];
n3 = 0:4;
x3 = fft(X3, 1);
g3 = exp(%i*2*%pi*2*n3/5).*x3;
G3 = fft(g3, -1);
disp(G3, "G:");
check_close("Exercise 3", G3, [2 9 5 6 1]);

