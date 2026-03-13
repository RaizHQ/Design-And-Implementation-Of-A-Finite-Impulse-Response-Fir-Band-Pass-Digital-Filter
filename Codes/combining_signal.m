% Parameters for all signals
Fs = 10000;              % Sampling frequency (Hz)
T = 1.5;                 % Duration of the signal (seconds)
t = 0:1/Fs:T;            % Time vector

% Frequency band setup for the original signal
num_bands = 5;           % Number of bands (including higher frequencies)
freqs_per_band = 12;     % Number of frequencies per band
base_frequency_low = 500; % Base frequency for the low frequencies (Hz)
base_frequency_high = 2000; % Base frequency for the higher frequencies (Hz)
band_spacing = 200;      % Frequency spacing between bands (Hz)
amplitude_range = [0.05, 0.2]; % Amplitude range for frequencies

original_signal = zeros(size(t)); % Initialize the original signal

% Generate the original signal with multiple bands and frequencies
% First, generate the low-frequency band (below 500 Hz is removed)
for band = 1:num_bands - 1
    if band == 1
        % Skip frequencies below 500 Hz
        continue
    end
    start_frequency = base_frequency_low + (band - 1) * band_spacing;
    for freq_idx = 1:freqs_per_band
        freq = start_frequency + (freq_idx - 1) * 10; % Spacing within the band
        amplitude = amplitude_range(1) + (amplitude_range(2) - amplitude_range(1)) * rand;
        original_signal = original_signal + amplitude * sin(2 * pi * freq * t);
    end
end

% Now add higher frequencies in the range of 2 kHz to 5 kHz
for band = num_bands - 1:num_bands
    start_frequency = base_frequency_high + (band - (num_bands - 1)) * band_spacing;
    for freq_idx = 1:freqs_per_band
        freq = start_frequency + (freq_idx - 1) * 100; % Increased spacing for higher frequency range
        amplitude = amplitude_range(1) + (amplitude_range(2) - amplitude_range(1)) * rand;
        original_signal = original_signal + amplitude * sin(2 * pi * freq * t);
    end
end

% Parameters for the noise signal (from noise.m)
num_bands_noise = 3;           % Number of bands in noise signal
freqs_per_band_noise = 12;     % Number of frequencies per band
base_frequency_noise = 10;     % Base frequency for noise signal (Hz)
band_spacing_noise = 20;       % Frequency spacing between noise bands (Hz)
amplitude_range_noise = [0.05, 0.2]; % Amplitude range for noise frequencies

noise_signal = zeros(size(t)); % Initialize the noise signal

% Generate noise signal
for band = 1:num_bands_noise
    start_frequency = base_frequency_noise + (band - 1) * band_spacing_noise;
    for freq_idx = 1:freqs_per_band_noise
        freq = start_frequency + (freq_idx - 1) * 10; % Spacing within the band
        if freq > 100  % Skip frequencies above 100Hz
            continue;
        end
        amplitude = amplitude_range_noise(1) + (amplitude_range_noise(2) - amplitude_range_noise(1)) * rand;
        noise_signal = noise_signal + amplitude * sin(2 * pi * freq * t);
    end
end

% Add low frequencies (below 80Hz) with some random amplitudes for noise
low_freqs_noise = [10, 30, 50, 70];  % Frequencies below 80Hz for noise
for f = low_freqs_noise
    amplitude = 0.2 + 0.3 * rand; % Random amplitude between 0.2 and 0.5
    noise_signal = noise_signal + amplitude * sin(2 * pi * f * t);
end

% Add the noise to the original signal to create the noisy signal
noisy_signal = original_signal + noise_signal;

% Apply the band-pass filter (using the band_pass_filter_2 function)
Hd = band_pass_filter_2;   % Create the filter object
filtered_signal = step(Hd, noisy_signal');  % Apply the filter (step function for filtering)

% Plot time-domain signals
figure;

% Plot Original Signal
subplot(4, 2, 1);
plot(t, original_signal);
xlabel('Time (s)');
ylabel('Magnitude');
title('Original Signal in Time Domain');
grid on;

% Plot Noise Signal
subplot(4, 2, 3);
plot(t, noise_signal);
xlabel('Time (s)');
ylabel('Magnitude');
title('Noise Signal in Time Domain');
grid on;

% Plot Noisy Signal (Original + Noise)
subplot(4, 2, 5);
plot(t, noisy_signal);
xlabel('Time (s)');
ylabel('Magnitude');
title('Noisy Signal in Time Domain');
grid on;

% Plot Filtered Signal
subplot(4, 2, 7);
plot(t, filtered_signal);
xlabel('Time (s)');
ylabel('Magnitude');
title('Filtered Signal in Time Domain');
grid on;

% Compute and plot frequency spectrum for Original Signal
n = length(original_signal);
f = (0:n-1) * (Fs / n); % Frequency vector
original_signal_fft = abs(fft(original_signal)); % Compute FFT

% Plot frequency spectrum of Original Signal
subplot(4, 2, 2);
plot(f(1:floor(n/2)), original_signal_fft(1:floor(n/2))); % Single-sided spectrum
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Frequency Spectrum of Original Signal');
grid on;

% Compute and plot frequency spectrum for Noise Signal
n = length(noise_signal);
noise_signal_fft = abs(fft(noise_signal)); % Compute FFT

% Plot frequency spectrum of Noise Signal
subplot(4, 2, 4);
plot(f(1:floor(n/2)), noise_signal_fft(1:floor(n/2))); % Single-sided spectrum
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Frequency Spectrum of Noise Signal');
grid on;

% Compute and plot frequency spectrum for Noisy Signal
n = length(noisy_signal);
noisy_signal_fft = abs(fft(noisy_signal)); % Compute FFT

% Plot frequency spectrum of Noisy Signal
subplot(4, 2, 6);
plot(f(1:floor(n/2)), noisy_signal_fft(1:floor(n/2))); % Single-sided spectrum
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Frequency Spectrum of Noisy Signal');
grid on;

% Compute and plot frequency spectrum for Filtered Signal
n = length(filtered_signal);
filtered_signal_fft = abs(fft(filtered_signal)); % Compute FFT

% Plot frequency spectrum of Filtered Signal
subplot(4, 2, 8);
plot(f(1:floor(n/2)), filtered_signal_fft(1:floor(n/2))); % Single-sided spectrum
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Frequency Spectrum of Filtered Signal');
grid on;
