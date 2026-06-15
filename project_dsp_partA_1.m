%for hann and hamming windows we found that M=40 and for the blackman
%window that M=60.Because L=M+1 we have the following plots

% Define the window lengths
M1 = 40;
M2=60;

% Generate the windows
hannWindow = hann(M1+1);
blackmanWindow = blackman(M2+1);
hammingWindow = hamming(M1+1);

% Plot Hann window
figure;
plot(hannWindow);
title('Hann Window');
xlabel('Sample');
ylabel('Amplitude');

% Plot Blackman window
figure;
plot(blackmanWindow);
title('Blackman Window');
xlabel('Sample');
ylabel('Amplitude');

% Plot Hamming window
figure;
plot(hammingWindow);
title('Hamming Window');
xlabel('Sample');
ylabel('Amplitude');
