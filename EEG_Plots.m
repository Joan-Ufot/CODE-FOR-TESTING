% 1. Load Data
data = readmatrix('patient_01_routine_EEG 3(in).csv', 'NumHeaderLines', 30);

% 2. Create Table
combined_data = array2table(data(:, [1, 3:21]), 'VariableNames', ...
    {'time_sec','Fp1','Fp2','F7','F3','Fz','F4','F8','T3','C3','Cz','C4','T4','T5','P3','Pz','P4','T6','O1','O2'});

% 3. Plot
s = stackedplot(combined_data, 'XVariable', 'time_sec');
grid on;

% 4. Add Labels
title('Patient 01: Refractory Epilepsy Evaluation (64 Hz)');
xlabel('Time (seconds)');
s.DisplayLabels = combined_data.Properties.VariableNames(2:end); % Clean labels

% 5. Add Event Markers (The "Clues")
hold on;
xline(120, '--r', 'Eyes Closed', 'LabelVerticalAlignment', 'bottom'); % 2 min
xline(360, '--r', 'Awake Rest', 'LabelVerticalAlignment', 'bottom');  % 6 min
xline(720, '--r', 'Drowsy', 'LabelVerticalAlignment', 'bottom');      % 12 min