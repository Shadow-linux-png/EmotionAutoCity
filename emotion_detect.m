function emotion = emotion_detect(input_type, file_path)
    % emotion_detect: Detect emotion from audio or handwriting image
    % input_type: 'audio' or 'image'
    % file_path: path to audio file (.wav) or image file (.jpg)
    % emotion: 'calm', 'neutral', 'stressed', 'angry'

    if strcmp(input_type, 'audio')
        % Load audio
        [y, fs] = audioread(file_path);

        % Extract features
        energy = rms(y);  % Root mean square energy
        pitch = mean(pitch(y, fs));  % Average pitch (requires Audio Toolbox, but for R2014, approximate)
        tempo = mean(tempo(y, fs));  % Average tempo (approximate)

        % Heuristic mapping to emotions
        if energy < 0.1 && pitch < 150 && tempo < 120
            emotion = 'calm';
        elseif energy < 0.2 && pitch < 200 && tempo < 140
            emotion = 'neutral';
        elseif energy > 0.3 && pitch > 180 && tempo > 130
            emotion = 'stressed';
        else
            emotion = 'angry';
        end

    elseif strcmp(input_type, 'image')
        % Load image
        img = imread(file_path);
        gray_img = rgb2gray(img);

        % Extract features
        stroke_density = sum(gray_img(:) < 128) / numel(gray_img);  % Fraction of dark pixels
        edges = edge(gray_img, 'canny');
        edge_activity = sum(edges(:)) / numel(edges);  % Fraction of edge pixels
        % Slant proxy: approximate using Hough transform for lines
        [H, theta, rho] = hough(edges);
        peaks = houghpeaks(H, 5);
        if isempty(peaks)
            slant = 0;
        else
            slant = mean(theta(peaks(:,2)));  % Average angle
        end

        % Heuristic mapping to emotions
        if stroke_density < 0.2 && edge_activity < 0.1 && abs(slant) < 10
            emotion = 'calm';
        elseif stroke_density < 0.3 && edge_activity < 0.15 && abs(slant) < 20
            emotion = 'neutral';
        elseif stroke_density > 0.4 && edge_activity > 0.2 && abs(slant) > 15
            emotion = 'stressed';
        else
            emotion = 'angry';
        end

    else
        error('Invalid input_type. Use ''audio'' or ''image''.');
    end
end
