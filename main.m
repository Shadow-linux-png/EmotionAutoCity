% main.m - Combined SynaptoSim + AutoConscious with emotion detection and runtime speech recording

clc;
clear;
close all;

% Parameters
num_people = 20;
num_cars = 10;
time_steps = 100;

% Ask user to choose input type for emotion detection
choice = menu('Select input type for emotion detection:', 'Record Speech', 'Use Audio File', 'Simulate Handwriting from Text');

switch choice
    case 1
        % Record speech at runtime
        fs = 8000; % Sampling frequency
        recObj = audiorecorder(fs, 16, 1);
        disp('Start speaking.')
        recordblocking(recObj, 5); % Record 5 seconds
        disp('End of recording.');

        % Save audio to file
        audio_filename = fullfile('helpers', 'runtime_speech.wav');
        y = getaudiodata(recObj);
        audiowrite(audio_filename, y, fs);

        % Ask user to input text transcription
        prompt = {'Please enter the text transcription of your speech:'};
        dlgtitle = 'Speech Transcription';
        dims = [1 50];
        definput = {''};
        answer = inputdlg(prompt, dlgtitle, dims, definput);

        if isempty(answer)
            disp('No transcription entered. Using default text.');
            transcription = '';
        else
            transcription = answer{1};
        end

        % Confirm transcription
        confirm = questdlg(['You entered: "', transcription, '". Is this correct?'], ...
            'Confirm Transcription', 'Yes', 'No', 'Yes');

        if strcmp(confirm, 'No')
            % Allow editing
            answer_edit = inputdlg({'Edit transcription:'}, 'Edit Transcription', [1 50], {transcription});
            if ~isempty(answer_edit)
                transcription = answer_edit{1};
            end
        end

        % Use recorded audio file for emotion detection
        emotion = emotion_detect('audio', audio_filename);

    case 2
        % Use existing audio file
        audio_filename = fullfile('helpers', 'audio_sample.wav');
        if exist(audio_filename, 'file')
            emotion = emotion_detect('audio', audio_filename);
        else
            disp('Audio file not found. Using default emotion: neutral');
            emotion = 'neutral';
        end

    case 3
        % Generate handwriting image from typed text
        prompt = {'Enter the text to simulate handwriting:'};
        dlgtitle = 'Handwriting Simulation';
        dims = [1 50];
        definput = {''};
        answer = inputdlg(prompt, dlgtitle, dims, definput);

        if isempty(answer) || isempty(answer{1})
            disp('No text entered. Using default emotion: neutral');
            emotion = 'neutral';
        else
            text_input = answer{1};
            % Generate image from text
            fig = figure('Visible', 'off');
            text(0.1, 0.5, text_input, 'FontSize', 20, 'FontName', 'Arial');
            axis off;
            frame = getframe(fig);
            img = frame.cdata;
            close(fig);

            % Save temp image
            image_filename = fullfile('helpers', 'temp_handwriting.jpg');
            imwrite(img, image_filename);

            % Detect emotion
            emotion = emotion_detect('image', image_filename);

            % Clean up
            delete(image_filename);
        end

    otherwise
        error('Invalid choice');
end

disp(['Detected emotion: ', emotion]);

% Load anomalies data if exists
anomalies_file = fullfile('data', 'anomalies.csv');
if exist(anomalies_file, 'file')
    fid = fopen(anomalies_file, 'r');
    data = textscan(fid, '%f%f%s', 'Delimiter', ',', 'HeaderLines', 1);
    fclose(fid);
    anomalies = [data{1}, data{2}]; % Only lat, lon for simplicity
else
    anomalies = [];
end

% Run SynaptoSim
[sync_levels, people_states] = synaptosim(num_people, emotion, time_steps);

% Run AutoConscious
[car_stresses, driving_styles] = autoconscious(num_cars, emotion, anomalies, time_steps);

% Visualize results
visualize_all(sync_levels, people_states, car_stresses, driving_styles, emotion);
