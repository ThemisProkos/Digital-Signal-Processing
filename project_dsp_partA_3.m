
%You should first run A2 question
% A3 question,the fvtool displays various plots of the filter characteristics, 
% including the magnitude and phase response, group delay, and step response.

%Hann Window
fvtool(fir1(M1, [0.3, 0.7], wn1))

%Hamming Window
fvtool(fir1(M2, [0.3, 0.7], wn2))

%BlackmanWindow
fvtool(fir1(M3, [0.3, 0.7], wn3))