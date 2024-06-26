% Parameters
fs = 4e6; % Sample frequency 4 MHz
N = 135; % Number of samples
sine_frequencies = [150e3, 149e3, 151e3, 5e3, 200e3]; % Sine wave frequencies
square_frequencies = [150e3, 16e3, 10e3, 200e3]; % Square wave frequencies
triangle_frequencies = [150e3, 149e3, 151e3, 5e3, 200e3]; % Triangle wave frequencies
phases = [0, 30, 45, 90, 120]; % Phases in degrees
target_frequency = 150e3; % Target frequency in Hz

% Open the file to write the expected results
expected_results_file = fopen('expected_results.txt', 'w');

% Loop through sine wave frequencies and phases to calculate magnitude squared values
for f = sine_frequencies
    for p = phases
        % Construct the filename to read the sine wave samples
        filename = sprintf('waveforms/sine_wave_%dHz_%ddeg.txt', f, p);
        sine_wave_12bit = load(filename);
        if length(sine_wave_12bit) ~= N
            error('The file %s does not contain %d samples.', filename, N);
        end
        magnitude_squared = goertzel_magnitude_squared(double(sine_wave_12bit), target_frequency, fs, N);
        fprintf(expected_results_file, 'sine_wave_%dHz_%ddeg: %d\n', f, p, magnitude_squared);
    end
end

% Loop through square wave frequencies and phases to calculate magnitude squared values
for f = square_frequencies
    for p = phases
        % Construct the filename to read the square wave samples
        filename = sprintf('waveforms/square_wave_%dHz_%ddeg.txt', f, p);
        square_wave_12bit = load(filename);
        if length(square_wave_12bit) ~= N
            error('The file %s does not contain %d samples.', filename, N);
        end
        magnitude_squared = goertzel_magnitude_squared(double(square_wave_12bit), target_frequency, fs, N);
        fprintf(expected_results_file, 'square_wave_%dHz_%ddeg: %d\n', f, p, magnitude_squared);
    end
end

% Loop through triangle wave frequencies and phases to calculate magnitude squared values
for f = triangle_frequencies
    for p = phases
        % Construct the filename to read the triangle wave samples
        filename = sprintf('waveforms/triangle_wave_%dHz_%ddeg.txt', f, p);
        triangle_wave_12bit = load(filename);
        if length(triangle_wave_12bit) ~= N
            error('The file %s does not contain %d samples.', filename, N);
        end
        magnitude_squared = goertzel_magnitude_squared(double(triangle_wave_12bit), target_frequency, fs, N);
        fprintf(expected_results_file, 'triangle_wave_%dHz_%ddeg: %d\n', f, p, magnitude_squared);
    end
end

% Close the results file
fclose(expected_results_file);

% Function to calculate expected magnitude squared using Goertzel algorithm
function magnitude_squared = goertzel_magnitude_squared(samples, target_freq, fs, num_samples)
    index = round(0.5 + (num_samples * target_freq / fs));
    omega = (2 * pi * index) / num_samples;
    coeff = 2 * cos(omega);
    s0 = 0;
    s1_D = 0;
    s2_D = 0;
    for i = 1:num_samples
        sample = samples(i);
        s0 = coeff * s1_D - s2_D + sample;
        s2_D = s1_D;
        s1_D = s0;
    end
    magnitude_squared = s1_D^2 + s2_D^2 - s1_D * s2_D * coeff;
    magnitude_squared = max(magnitude_squared, 0); % Ensure non-negative result
    magnitude_squared = round(magnitude_squared); % Convert to integer
end
