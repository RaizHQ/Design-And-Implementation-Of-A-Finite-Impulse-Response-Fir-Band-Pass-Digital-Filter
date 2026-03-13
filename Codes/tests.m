% Filtering.m
% Script to generate signals, combine them, filter, and plot time and frequency domains.

% Sampling Frequency
Fs = 127.324; % Same as used in the FIR filter
Ts = 1 / Fs; % Sampling period
t = 0:Ts:0.1; % Time vector for 0.1 seconds

% Generate original signal (25Hz to 40Hz pulses with 1 microsecond idle gap)
frequencies = linspace(25, 40, 10); % 10 frequencies in the range 25Hz to 40Hz
pulse_duration = 0.005; % 5ms duration for each pulse
original_signal = zeros(size(t));
for i = 1:length(frequencies)
    pulse_start = (i-1) * (pulse_duration + 1e-6); % Start time of each pulse
    pulse_end = pulse_start + pulse_duration; % End time of the pulse
    pulse_indices = (t >= pulse_start) & (t < pulse_end);
    original_signal(pulse_indices) = sin(2 * pi * frequencies(i) * t(pulse_indices));
end

% Generate noise signal (500Hz to 5000Hz with 12 frequencies)
noise_frequencies = linspace(500, 5000, 12); % 12 frequencies in the range 500Hz to 5000Hz
noise_signal = sum(sin(2 * pi * noise_frequencies' * t), 1);

% Combine original signal and noise signal
Combined_signal = original_signal + noise_signal;

% Apply the FIR Bandpass filter
Hd = band_pass_filter_2; % Use the filter function
Filtered_Signal = step(Hd, Combined_signal);

% Plot time-domain signals
figure;
subplot(4,1,1);
plot(t, original_signal);
title('Original Signal (Time Domain)');
xlabel('Time (s)'); ylabel('Amplitude');

subplot(4,1,2);
plot(t, noise_signal);
title('Noise Signal (Time Domain)');
xlabel('Time (s)'); ylabel('Amplitude');

subplot(4,1,3);
plot(t, Combined_signal);
title('Combined Signal (Time Domain)');
xlabel('Time (s)'); ylabel('Amplitude');

subplot(4,1,4);
plot(t, Filtered_Signal);
title('Filtered Signal (Time Domain)');
xlabel('Time (s)'); ylabel('Amplitude');

% Plot frequency-domain signals
nfft = 2^nextpow2(length(t)); % FFT points
frequencies_fft = Fs * (0:(nfft/2)) / nfft; % Frequency axis

% Compute FFTs
original_fft = abs(fft(original_signal, nfft)/length(t));
noise_fft = abs(fft(noise_signal, nfft)/length(t));
combined_fft = abs(fft(Combined_signal, nfft)/length(t));
filtered_fft = abs(fft(Filtered_Signal, nfft)/length(t));

% Plot frequency domain
figure;
subplot(4,1,1);
plot(frequencies_fft, 2 * original_fft(1:nfft/2+1));
title('Original Signal (Frequency Domain)');
xlabel('Frequency (Hz)'); ylabel('Amplitude');

subplot(4,1,2);
plot(frequencies_fft, 2 * noise_fft(1:nfft/2+1));
title('Noise Signal (Frequency Domain)');
xlabel('Frequency (Hz)'); ylabel('Amplitude');

subplot(4,1,3);
plot(frequencies_fft, 2 * combined_fft(1:nfft/2+1));
title('Combined Signal (Frequency Domain)');
xlabel('Frequency (Hz)'); ylabel('Amplitude');

subplot(4,1,4);
plot(frequencies_fft, 2 * filtered_fft(1:nfft/2+1));
title('Filtered Signal (Frequency Domain)');
xlabel('Frequency (Hz)'); ylabel('Amplitude');
