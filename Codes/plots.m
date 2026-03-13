% Call the band_pass_filter_1 function to get the filter object
Hd = band_pass_filter_1;

% Extract filter coefficients
b = Hd.Numerator;

% Sampling Frequency
Fs = 127.324; % Hz

% Plot Impulse Response
figure;
[h, n] = impz(b, 1); % Compute impulse response
t = n / Fs; % Convert sample indices to time in seconds
stem(t, h, 'filled'); % Use stem plot for discrete-time signals
title('Impulse Response of the FIR Bandpass Filter');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

% Plot Magnitude Response
figure;
[H, f] = freqz(b, 1, 1024, Fs); % Frequency response
plot(f, abs(H));
title('Magnitude Response of the FIR Bandpass Filter');
xlabel('Frequency (Hz)');
ylabel('|H(f)|');
grid on;

% Zoom into the passband
figure;
passband_indices = find(f >= 31.831 & f <= 47.746); % Passband frequencies
plot(f(passband_indices), abs(H(passband_indices)));
title('Magnitude Response (Passband)');
xlabel('Frequency (Hz)');
ylabel('|H(f)|');
grid on;

% Plot Phase Response
figure;
[phi, f] = phasez(b, 1, 1024, Fs); % Phase response
plot(f, unwrap(phi)); % Unwrap phase for clarity
title('Phase Response of the FIR Bandpass Filter');
xlabel('Frequency (Hz)');
ylabel('Phase (radians)');
grid on;

% Plot Frequency Response (Magnitude and Phase Together)
figure;
freqz(b, 1, 1024, Fs); % Combined response
title('Frequency Response of the FIR Bandpass Filter');
