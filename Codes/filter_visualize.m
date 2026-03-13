

% Main script to use and visualize the filter
% Call the filter design function
Hd = band_pass_filter_1;

% Extract filter coefficients
b = Hd.Numerator; % FIR filter numerator coefficients

% Visualize the filter using fvtool
disp('Opening FVTool for complete filter visualization...');
fvtool(Hd); % Opens FVTool for filter object visualization

% Additional analysis using fvtool
disp('Showing specific analyses with FVTool...');

% Magnitude and phase response (with fftshift applied)
figure;
[H, F] = freqz(b, 1, 1024); % Compute the frequency response
H_shifted = fftshift(H);        % Apply fftshift to the frequency response
F_shifted = fftshift(F);        % Apply fftshift to the frequency axis

plot(F_shifted, abs(H_shifted)); % Plot the magnitude response with fftshift
title('Magnitude Response');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;

% Magnitude and phase response
fvtool(b, 1, 'Analysis', 'freq'); 

% Impulse response
fvtool(b, 1, 'Analysis', 'impulse');

% Step response
fvtool(b, 1, 'Analysis', 'step');

disp('All visualizations have been displayed!');
