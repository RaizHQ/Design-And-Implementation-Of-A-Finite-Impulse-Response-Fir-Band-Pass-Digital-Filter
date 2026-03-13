function signal = generateOriginalSignal(Fs, T, num_bands, amplitude_range)
    t = 0:1/Fs:T;
    base_frequency_low = 500;
    band_spacing = 200;
    signal = zeros(size(t));

    for band = 2:num_bands  % Skip first band (below 500 Hz)
        start_frequency = base_frequency_low + (band - 1) * band_spacing;
        for freq_idx = 1:12  % freqs_per_band = 12
            freq = start_frequency + (freq_idx - 1) * 10; % Spacing within band
            amplitude = amplitude_range(1) + (amplitude_range(2) - amplitude_range(1)) * rand;
            signal = signal + amplitude * sin(2 * pi * freq * t);
        end
    end
end
