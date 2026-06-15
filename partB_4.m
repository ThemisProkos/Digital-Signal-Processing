N=8192;

% Case L = 64
L1=64;
n1=[-L1/2:1:L1/2-1];
x1= -40*(sinc(n1/2))+cos(pi*n1/16)+cos(pi*n1/8)+cos(pi*n1/4);
x1(L1/2+1)=80+x1(L1/2+1);
%Hamming window 
wr1=hamming(L1);
z1_hamming = wr1 .* x1';
z1_rectangular = rectwin(L1) .* x1'; % Rectangular window for comparison
n1_1 = linspace(0, pi, N);
y1_hamming = abs(fft(z1_hamming, N));
y1_rectangular = abs(fft(z1_rectangular, N));

% Case L = 128
L2=128;
n2=[-L2/2:1:L2/2-1];
x2= -40*(sinc(n2/2))+cos(pi*n2/16)+cos(pi*n2/8)+cos(pi*n2/4);
x2(L2/2+1)=80+x2(L2/2+1);
%Hamming window
wr2=hamming(L2);
z2_hamming = wr2 .* x2';
z2_rectangular = rectwin(L2) .* x2'; % Rectangular window for comparison
n1_2 = linspace(0, pi, N);
y2_hamming = abs(fft(z2_hamming, N));
y2_rectangular = abs(fft(z2_rectangular, N));

% Plotting
figure;
subplot(2, 1, 1);
plot(n1_1, y1_hamming, 'b', n1_1, y1_rectangular, 'r');
xlabel('Frequency');
ylabel('Magnitude');
title('L = 64: Hamming vs Rectangular Window');
legend('Hamming', 'Rectangular');

subplot(2, 1, 2);
plot(n1_2, y2_hamming, 'b', n1_2, y2_rectangular, 'r');
xlabel('Frequency');
ylabel('Magnitude');
title('L = 128: Hamming vs Rectangular Window');
legend('Hamming', 'Rectangular');