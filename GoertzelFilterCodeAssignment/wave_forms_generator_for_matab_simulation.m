% Parameters
fs = 4e6; % Sample frequency 4 MHz
Ns = [135, 400]; % Number of samples for different cases
sine_frequencies = [150e3, 149e3, 151e3, 5e3, 200e3]; % Sine wave frequencies
square_frequencies = [150e3, 16e3, 10e3, 200e3]; % Square wave frequencies
triangle_frequencies = [150e3, 149e3, 151e3, 5e3, 200e3]; % Triangle wave frequencies
phases = [0, 30, 45, 90, 120]; % Phases in degrees

% Create directories to save the waveform files
output_dirs = {'waveforms', 'waveforms_matlab_simulation'};
for i = 1:length(output_dirs)
    if ~exist(output_dirs{i}, 'dir')
        mkdir(output_dirs{i});
    end
end

% Generate and save waveforms
for N = Ns
    for f = sine_frequencies
        for p = phases
            t = (0:N-1) / fs; % Time vector
            phase_rad = deg2rad(p); % Convert phase to radians

            % Sine wave
            sine_wave = 0.5 * (1 + sin(2 * pi * f * t + phase_rad)); % Sine wave (normalized)
            sine_wave_12bit = uint16(sine_wave * 4095); % Convert to 12-bit unsigned

            % Save to both directories
            for i = 1:length(output_dirs)
                save_waveform(output_dirs{i}, 'sine', f, p, N, sine_wave_12bit);
            end
        end
    end

    for f = square_frequencies
        for p = phases
            t = (0:N-1) / fs; % Time vector
            phase_rad = deg2rad(p); % Convert phase to radians

            % Square wave
            square_wave = 0.5 * (1 + square(2 * pi * f * t + phase_rad)); % Square wave (normalized)
            square_wave_12bit = uint16(square_wave * 4095); % Convert to 12-bit unsigned

            % Save to both directories
            for i = 1:length(output_dirs)
                save_waveform(output_dirs{i}, 'square', f, p, N, square_wave_12bit);
            end
        end
    end

    for f = triangle_frequencies
        for p = phases
            t = (0:N-1) / fs; % Time vector
            phase_rad = deg2rad(p); % Convert phase to radians

            % Triangle wave
            triangle_wave = 0.5 * (1 + sawtooth(2 * pi * f * t + phase_rad, 0.5)); % Triangle wave (normalized)
            triangle_wave_12bit = uint16(triangle_wave * 4095); % Convert to 12-bit unsigned

            % Save to both directories
            for i = 1:length(output_dirs)
                save_waveform(output_dirs{i}, 'triangle', f, p, N, triangle_wave_12bit);
            end
        end
    end
end

% Function to save waveform data to a file
function save_waveform(output_dir, wave_type, f, p, N, waveform_12bit)
    filename = sprintf('%s/%s_wave_%dHz_%ddeg_N%d.txt', output_dir, wave_type, f, p, N);
    fileID = fopen(filename, 'w');
    fprintf(fileID, '%d\n', waveform_12bit);
    fclose(fileID);
end
