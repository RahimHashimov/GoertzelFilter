fs = 4e6;         % Sample frequency (4 MHz)
N = 135;          % Number of samples
freqs = [150e3, 149e3, 151e3, 5e3, 200e3]; % Frequencies
phases = [0, 30, 45, 90, 120]; % Phase angles in degrees
amp = 2047;       % Amplitude for 12-bit unsigned (offset binary)

for f = freqs
    for phase = phases
        % Generate time vector
        t = (0:N-1) / fs;
        
        % Calculate phase in radians
        phase_rad = deg2rad(phase);
        
        % Generate sine wave
        sine_wave = amp * (1 + sin(2 * pi * f * t + phase_rad));
        
        % Convert to 12-bit unsigned binary offset
        sine_wave = round(sine_wave);
        sine_wave(sine_wave < 0) = 0;
        sine_wave(sine_wave > 4095) = 4095;
        
        
        filename = sprintf('sine_%dkHz_%ddeg.txt', f/1e3, phase);
        fid = fopen(filename, 'w');
        fprintf(fid, '%d\n', sine_wave);
        fclose(fid);
    end
end
