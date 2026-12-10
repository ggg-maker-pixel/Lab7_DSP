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

rand("seed",2627);

mprintf("\nEXERCISE 8\n");
x8 = rand(1,126);
g8 = rand(1,126);
y81 = conv(x8,g8);
y82 = fft(fft([x8 zeros(1,120)],-1).*fft([g8 zeros(1,120)],-1),1);
y83 = fft(fft([x8 zeros(1,125)],-1).*fft([g8 zeros(1,125)],-1),1);
y84 = fft(fft([x8 zeros(1,130)],-1).*fft([g8 zeros(1,130)],-1),1);
mprintf("Output lengths: %d, %d, %d, %d\n",length(y81),length(y82),length(y83),length(y84));
check_close("Method 3 vs conv", y83,y81);
check_close("Method 4 first 251 samples vs conv", y84(1:251),y81);
check_close("Method 4 last five samples", y84(252:256),zeros(1,5));
y82expected = y81(1:246);
y82expected(1:5) = y82expected(1:5)+y81(247:251);
check_close("Method 2 circular aliasing formula",y82,y82expected);
mprintf("Method 2 error against first 246 linear samples = %.6e\n",max(abs(y82-y81(1:246))));

repetitions = 1000;
tic();
for r = 1:repetitions
    yt = conv(x8,g8);
end
t1 = toc()/repetitions;
tic();
for r = 1:repetitions
    yt = fft(fft([x8 zeros(1,125)],-1).*fft([g8 zeros(1,125)],-1),1);
end
t3 = toc()/repetitions;
tic();
for r = 1:repetitions
    yt = fft(fft([x8 zeros(1,130)],-1).*fft([g8 zeros(1,130)],-1),1);
    yt = yt(1:251);
end
t4 = toc()/repetitions;
mprintf("Average seconds per call: method 1 = %.6e; method 3 = %.6e; method 4 = %.6e\n",t1,t3,t4);
mprintf("\nAll numerical checks passed if execution reaches this line.\n");

