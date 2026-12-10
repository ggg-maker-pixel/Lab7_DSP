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

mprintf("\nEXERCISE 5\n");
N = 20;
n5 = 0:N-1;
x5 = sin(2*%pi*2*n5/N);
X5 = fft(x5, -1);
X5expected = zeros(1,N);
X5expected(3) = -10*%i;
X5expected(19) = 10*%i;
check_close("Exercise 5", X5, X5expected);
disp([n5' x5'], "Columns: n, x(n)");
disp([n5' real(X5)' imag(X5)'], "Columns: k, real(X), imag(X)");
scf(5); clf();
plot2d3(n5, x5);
xtitle("Exercise 5: discrete-time signal", "n", "x(n)");
xgrid();
xs2png(gcf(), "exercise5_signal.png");
scf(15); clf();
plot2d3(n5, abs(X5));
xtitle("Exercise 5: DFT magnitude", "k", "abs(X(k))");
xgrid();
xs2png(gcf(), "exercise5_spectrum.png");

