% Parameters
fs = 4e6; % Sample frequency 4 MHz
Ns = [135, 400]; % Number of samples
frequencies = [150e3, 149e3, 151e3, 5e3, 200e3]; % Frequencies
phases = [0, 30, 45, 90, 120]; % Phases in degrees

% Create a directory to save the waveform files
output_dir = 'waveforms_matlab_simulation';
if ~exist(output_dir, 'dir')
    mkdir(output_dir);
end

% Generate and save waveforms
for N = Ns
    for f = frequencies
        for p = phases
            t = (0:N-1) / fs; % Time vector
            phase_rad = deg2rad(p); % Convert phase to radians
            
            % Sine wave
            sine_wave = 0.5 * (1 + sin(2 * pi * f * t + phase_rad)); % Sine wave (normalized)
            sine_wave_12bit = uint16(sine_wave * 4095); % Convert to 12-bit unsigned
            % Save to file
            filename = sprintf('%s/sine_wave_%dHz_%ddeg_N%d.txt', output_dir, f, p, N);
            fileID = fopen(filename, 'w');
            fprintf(fileID, '%d\n', sine_wave_12bit);
            fclose(fileID);
            
            % Square wave
            square_wave = 0.5 * (1 + square(2 * pi * f * t + phase_rad)); % Square wave (normalized)
            square_wave_12bit = uint16(square_wave * 4095); % Convert to 12-bit unsigned
            % Save to file
            filename = sprintf('%s/square_wave_%dHz_%ddeg_N%d.txt', output_dir, f, p, N);
            fileID = fopen(filename, 'w');
            fprintf(fileID, '%d\n', square_wave_12bit);
            fclose(fileID);
            
            % Triangle wave
            triangle_wave = 0.5 * (1 + sawtooth(2 * pi * f * t + phase_rad, 0.5)); % Triangle wave (normalized)
            triangle_wave_12bit = uint16(triangle_wave * 4095); % Convert to 12-bit unsigned
            % Save to file
            filename = sprintf('%s/triangle_wave_%dHz_%ddeg_N%d.txt', output_dir, f, p, N);
            fileID = fopen(filename, 'w');
            fprintf(fileID, '%d\n', triangle_wave_12bit);
            fclose(fileID);
        end
    end
end
