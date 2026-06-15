
%part A question 4.You should first run the other scripts in order this one
%to work cause it needs the windows functions

% Define parameters
nw1a=0.2;
nw1b=0.4;
nw2a=0.6;
nw2b=0.8;

NN=8192;
NN0=1;
NN1=ceil(NN/2*nw1a);
NN2=ceil(NN/2*nw1b);
NN3=ceil(NN/2*nw2a);
NN4=ceil(NN/2*nw2b);
NN5=NN/2;

% Generate FIR filters and their FFTs
hfir_hann = hd_hann .* wn1;
hfir_hamming = hd_hamming .* wn2;
hfir_blackman = hd_blackman .* wn3;

Hc_hann = abs(fft(hfir_hann, NN));
Hc_hamming = abs(fft(hfir_hamming, NN));
Hc_blackman = abs(fft(hfir_blackman, NN));

% Calculate error functions
Ec_hann = [Hc_hann(NN0:NN1); zeros(NN2-NN1, 1); abs(1-Hc_hann(NN2:NN3)); zeros(NN4-NN3, 1); Hc_hann(NN4:NN5)];
Ec_hamming = [Hc_hamming(NN0:NN1); zeros(NN2-NN1, 1); abs(1-Hc_hamming(NN2:NN3)); zeros(NN4-NN3, 1); Hc_hamming(NN4:NN5)];
Ec_blackman = [Hc_blackman(NN0:NN1); zeros(NN2-NN1, 1); abs(1-Hc_blackman(NN2:NN3)); zeros(NN4-NN3, 1); Hc_blackman(NN4:NN5)];

% Calculate maximum deviation delta and convert to dB
delta_max_hann = max(Ec_hann); % Maximum deviation for Hann window
delta_max_hamming = max(Ec_hamming); % Maximum deviation for Hamming window
delta_max_blackman = max(Ec_blackman); % Maximum deviation for Blackman window

delta_dB_hann = 20*log10(delta_max_hann); % Maximum deviation in dB for Hann window
delta_dB_hamming = 20*log10(delta_max_hamming); % Maximum deviation in dB for Hamming window
delta_dB_blackman = 20*log10(delta_max_blackman); % Maximum deviation in dB for Blackman window

disp(['Maximum deviation delta (dB) for Hann window is: ', num2str(delta_dB_hann)]);
disp(['Maximum deviation delta (dB) for Hamming window is: ', num2str(delta_dB_hamming)]);
disp(['Maximum deviation delta (dB) for Blackman window is: ', num2str(delta_dB_blackman)]);


% Plot error functions
figure;

subplot(3,1,1);
plot((0:NN/2-1)/NN, Ec_hann(1:NN/2));
title('Error Function for Hann Window');
xlabel('Frequency (normalized)');
ylabel('Error');

subplot(3,1,2);
plot((0:NN/2-1)/NN, Ec_hamming(1:NN/2));
title('Error Function for Hamming Window');
xlabel('Frequency (normalized)');
ylabel('Error');

subplot(3,1,3);
plot((0:NN/2-1)/NN, Ec_blackman(1:NN/2));
title('Error Function for Blackman Window');
xlabel('Frequency (normalized)');
ylabel('Error');
