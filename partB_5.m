f1=figure;
N=8192;
L1=128;
n1=[-L1/2:1:L1/2-1];
x1= -40*(sinc(n1/2))+cos(pi*n1/16)+cos(pi*n1/8)+cos(pi*n1/4);
x1(L1/2+1)=80+x1(L1/2+1);
%Hamming window 
wr1=hamming(L1);
z1= wr1 .* x1';
n1_1=linspace(0, pi, N);
y1=abs(fft(z1, N));

%We use the hann window from PART_A.
M=40;
wn = hann(M+1);

%Plot the result of the multiplication between the signals.
b1=fir1(M, [0.3, 0.7], wn).*y1;
plot(n1_1, b1);