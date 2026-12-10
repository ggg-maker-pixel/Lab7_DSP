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

function c = linear_fft(a, b)
    a = matrix(a, 1, -1);
    b = matrix(b, 1, -1);
    La = length(a);
    Lb = length(b);
    if La == 0 | Lb == 0 then
        error("Inputs must be nonempty.");
    end
    L = La+Lb-1;
    M = 2^ceil(log(L)/log(2));
    ap = [a zeros(1, M-La)];
    bp = [b zeros(1, M-Lb)];
    cp = fft(fft(ap, -1).*fft(bp, -1), 1);
    c = cp(1:L);
endfunction

rand("seed",2627);

mprintf("\nEXERCISE 7\n");
a7 = [1 2 3];
b7 = [4 5];
c7fft = linear_fft(a7,b7);
c7conv = conv(a7,b7);
disp(c7fft, "FFT linear convolution:");
disp(c7conv, "Scilab conv:");
check_close("Exercise 7: hand result", c7fft, [4 13 22 15]);
check_close("Exercise 7: conv", c7fft, c7conv);
a7complex = rand(1,7)+%i*rand(1,7);
b7complex = rand(1,11)+%i*rand(1,11);
check_close("Exercise 7: unequal complex inputs", linear_fft(a7complex,b7complex), conv(a7complex,b7complex));

