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

function c = circular_fft(a, b)
    a = matrix(a, 1, -1);
    b = matrix(b, 1, -1);
    N = length(a);
    if N == 0 | length(b) <> N then
        error("Inputs must have the same nonzero length.");
    end
    c = fft(fft(a, -1).*fft(b, -1), 1);
endfunction

g4 = [1 2 1 -1];
h4 = [0 1/3 -1/3 1/3];
rand("seed",2627);

mprintf("\nEXERCISE 6\n");
c6direct = circular_direct(g4,h4);
c6fft = circular_fft(g4,h4);
disp(c6direct, "Direct circular convolution:");
disp(c6fft, "FFT circular convolution:");
check_close("Exercise 6: given data", c6fft, c6direct);
rand("seed", 2627);
a6 = rand(1,9)+%i*rand(1,9);
b6 = rand(1,9)+%i*rand(1,9);
check_close("Exercise 6: complex data", circular_fft(a6,b6), circular_direct(a6,b6));
check_close("Exercise 6: analytical reference", c6fft, [0 1 0 0]);
check_close("Exercise 6: frequency-domain identity", fft(circular_direct(a6,b6),-1), fft(a6,-1).*fft(b6,-1));


