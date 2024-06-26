% Parameters
fs = 4e6; % Sample frequency 4 MHz
N = 135; % Number of samples for initial plots
sine_frequencies = [150e3, 149e3, 151e3, 5e3, 200e3]; % Sine wave frequencies
square_frequencies = [150e3, 16e3, 10e3, 200e3]; % Square wave frequencies
triangle_frequencies = [150e3, 149e3, 151e3, 5e3, 200e3]; % Triangle wave frequencies
phases = [0, 30, 45, 90, 120]; % Phases in degrees
target_frequency = 150e3; % Target frequency in Hz

% Base directory for waveforms
waveform_base_dir = 'D:/Microelectronics_HWSW Co-Design/waveforms_matlab_simulation/';

% Initialize results
results_sine = [];
results_square = [];
results_triangle = [];

% Loop through frequencies and phases to calculate magnitude squared values for N=135
for f = sine_frequencies
    for p = phases
        try
            % Construct the filename to read the sine wave samples for N=135
            filename = sprintf('%ssine_wave_%dHz_%ddeg_N135.txt', waveform_base_dir, f, p);
            if isfile(filename)
                sine_wave_12bit = load(filename);
                disp(['Loaded: ', filename]); % Debugging
                magnitude_squared_sine = goertzel_magnitude_squared(double(sine_wave_12bit), target_frequency, fs, N);
                results_sine = [results_sine; f/1e3, p, magnitude_squared_sine]; % Store frequency in kHz
            else
                disp(['File not found: ', filename]); % Debugging
            end
        catch ME
            disp(['Error processing file: ', filename]); % Debugging
            disp(ME.message); % Debugging
        end
    end
end

for f = square_frequencies
    for p = phases
        try
            % Construct the filename to read the square wave samples for N=135
            filename = sprintf('%ssquare_wave_%dHz_%ddeg_N135.txt', waveform_base_dir, f, p);
            if isfile(filename)
                square_wave_12bit = load(filename);
                disp(['Loaded: ', filename]); % Debugging
                magnitude_squared_square = goertzel_magnitude_squared(double(square_wave_12bit), target_frequency, fs, N);
                results_square = [results_square; f/1e3, p, magnitude_squared_square]; % Store frequency in kHz
            else
                disp(['File not found: ', filename]); % Debugging
            end
        catch ME
            disp(['Error processing file: ', filename]); % Debugging
            disp(ME.message); % Debugging
        end
    end
end

for f = triangle_frequencies
    for p = phases
        try
            % Construct the filename to read the triangle wave samples for N=135
            filename = sprintf('%striangle_wave_%dHz_%ddeg_N135.txt', waveform_base_dir, f, p);
            if isfile(filename)
                triangle_wave_12bit = load(filename);
                disp(['Loaded: ', filename]); % Debugging
                magnitude_squared_triangle = goertzel_magnitude_squared(double(triangle_wave_12bit), target_frequency, fs, N);
                results_triangle = [results_triangle; f/1e3, p, magnitude_squared_triangle]; % Store frequency in kHz
            else
                disp(['File not found: ', filename]); % Debugging
            end
        catch ME
            disp(['Error processing file: ', filename]); % Debugging
            disp(ME.message); % Debugging
        end
    end
end

% Display results for debugging
disp('Results for Sine Waves (N=135):');
disp(results_sine);
disp('Results for Square Waves (N=135):');
disp(results_square);
disp('Results for Triangle Waves (N=135):');
disp(results_triangle);

% Generate xtick values at 10 kHz increments
xtick_values = 0:10:200;

% Plot results for sine waves
figure;
if ~isempty(results_sine)
    hold on;
    for p = phases
        indices = results_sine(:,2) == p;
        if any(indices)
            bar(results_sine(indices,1) + 0.1 * p, results_sine(indices,3), 'DisplayName', sprintf('%d°', p), 'BarWidth', 0.4); % Adjust bar width and position
        end
    end
    title('Magnitude Squared for Sine Waves (N=135)');
    xlabel('Frequencies (kHz)');
    ylabel('Magnitude^2');
    xlim([0 200]); % Adjust x-axis limit to maximum frequency in kHz
    ylim([0 1e9]); % Adjust y-axis limit for better visualization
    xticks(xtick_values); % Set x-axis ticks to 10 kHz increments
    legend show;
    hold off;
else
    title('No Sine Wave Data (N=135)');
end

% Plot results for square waves
figure;
if ~isempty(results_square)
    hold on;
    for p = phases
        indices = results_square(:,2) == p;
        if any(indices)
            bar(results_square(indices,1) + 0.1 * p, results_square(indices,3), 'DisplayName', sprintf('%d°', p), 'BarWidth', 0.4); % Adjust bar width and position
        end
    end
    title('Magnitude Squared for Square Waves (N=135)');
    xlabel('Frequencies (kHz)');
    ylabel('Magnitude^2');
    xlim([0 200]); % Adjust x-axis limit to maximum frequency in kHz
    ylim([0 1e9]); % Adjust y-axis limit for better visualization
    xticks(xtick_values); % Set x-axis ticks to 10 kHz increments
    legend show;
    hold off;
else
    title('No Square Wave Data (N=135)');
end

% Plot results for triangle waves
figure;
if ~isempty(results_triangle)
    hold on;
    for p = phases
        indices = results_triangle(:,2) == p;
        if any(indices)
            bar(results_triangle(indices,1) + 0.1 * p, results_triangle(indices,3), 'DisplayName', sprintf('%d°', p), 'BarWidth', 0.4); % Adjust bar width and position
        end
    end
    title('Magnitude Squared for Triangle Waves (N=135)');
    xlabel('Frequencies (kHz)');
    ylabel('Magnitude^2');
    xlim([0 200]); % Adjust x-axis limit to maximum frequency in kHz
    ylim([0 1e9]); % Adjust y-axis limit for better visualization
    xticks(xtick_values); % Set x-axis ticks to 10 kHz increments
    legend show;
    hold off;
else
    title('No Triangle Wave Data (N=135)');
end

% Additional plot for sine waves with N=400
N_new = 400; % New number of samples
results_sine_N400 = [];
for f = sine_frequencies
    for p = phases
        try
            % Construct the filename to read the sine wave samples for N=400
            filename = sprintf('%ssine_wave_%dHz_%ddeg_N400.txt', waveform_base_dir, f, p);
            if isfile(filename)
                sine_wave_12bit = load(filename);
                disp(['Loaded: ', filename]); % Debugging
                magnitude_squared_sine = goertzel_magnitude_squared(double(sine_wave_12bit), target_frequency, fs, N_new);
                results_sine_N400 = [results_sine_N400; f/1e3, p, magnitude_squared_sine]; % Store frequency in kHz
            else
                disp(['File not found: ', filename]); % Debugging
            end
        catch ME
            disp(['Error processing file: ', filename]); % Debugging
            disp(ME.message); % Debugging
        end
    end
end

% Display results for N=400 debugging
disp('Results for Sine Waves with N=400:');
disp(results_sine_N400);

% Plot results for sine waves with N=400
figure;
if ~isempty(results_sine_N400)
    hold on;
    for p = phases
        indices = results_sine_N400(:,2) == p;
        if any(indices)
            bar(results_sine_N400(indices,1) + 0.1 * p, results_sine_N400(indices,3), 'DisplayName', sprintf('%d°', p), 'BarWidth', 0.4); % Adjust bar width and position
        end
    end
    title('Magnitude Squared for Sine Waves (N=400)');
    xlabel('Frequencies (kHz)');
    ylabel('Magnitude Square (x10^8)');
    xlim([0 200]); % Adjust x-axis limit to maximum frequency in kHz
    ylim([0 25e8]); % Adjust y-axis limit for better visualization
    xticks(xtick_values); % Set x-axis ticks to 10 kHz increments
    yticks(0:5e8:25e8); % Custom y-tick values
    % Format y-tick labels to include x10^8 once at the top
    yticklabels(arrayfun(@(x) sprintf('%d', x), 0:5:25, 'UniformOutput', false));
    ylabel('Magnitude Square');
    text(0, 25e8, '\times10^8', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'left', 'FontSize', 10);
    legend show;
    hold off;
else
    title('No Sine Wave Data for N=400');
end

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
end
