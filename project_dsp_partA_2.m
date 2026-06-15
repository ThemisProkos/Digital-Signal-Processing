%%% For Hann and Hamming windows, we use M=40 so L=M+1=41
%%% For Blackman window, M is 60 so L=M+1=61

M1=40;
M2=40;
M3=60;

%% the window type can be Hann, Hamming or Blackman

wn1=hann(M1+1);
wn2=hamming(M2+1);
wn3=blackman(M3+1);

%% We multiply the ideal impulse response with the appropriate window

% For Hann window
n = linspace(0, M1, M1+1);
hd1 = -0.3 * sinc(0.3*(n-(M1/2)));
hd2 = 0.7 * sinc(0.7*(n-(M1/2)));
hd_hann = hd1 + hd2;
hd_hann = hd_hann';
hfir_hann = hd_hann .* wn1;

f1 = figure;
plot(hfir_hann,'Color','red','LineWidth',1); % you can use stem instead of plot
title('FIR filter using Hann Window')
xlabel('Sample')
ylabel('Amplitude')

% For Hamming window
n = linspace(0, M2, M2+1);
hd1 = -0.3 * sinc(0.3*(n-(M2/2)));
hd2 = 0.7 * sinc(0.7*(n-(M2/2)));
hd_hamming = hd1 + hd2;
hd_hamming = hd_hamming';
hfir_hamming = hd_hamming .* wn2;

f2 = figure;
plot(hfir_hamming,'Color','Blue','LineWidth',1) %you can use stem instead of plot
title('FIR filter using Hamming Window')
xlabel('Sample')
ylabel('Amplitude')

% For Blackman window
n = linspace(0, M3, M3+1);
hd1 = -0.3 * sinc(0.3*(n-(M3/2)));
hd2 = 0.7 * sinc(0.7*(n-(M3/2)));
hd_blackman = hd1 + hd2;
hd_blackman = hd_blackman';
hfir_blackman = hd_blackman .* wn3;

f3 = figure;
plot(hfir_blackman,'Color','Green','LineWidth',1) %you can use stem instead of plot
title('FIR filter using Blackman Window')
xlabel('Sample')
ylabel('Amplitude')




