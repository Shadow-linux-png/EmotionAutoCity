function [car_stresses, driving_styles] = autoconscious(num_cars, emotion, anomalies, time_steps)
    % autoconscious: Simulate emotion-aware cars
    % num_cars: number of cars
    % emotion: current emotion ('calm', 'neutral', 'stressed', 'angry')
    % anomalies: matrix of anomalies [lat, lon, type]
    % time_steps: number of simulation steps
    % car_stresses: matrix of car stress levels over time
    % driving_styles: matrix of driving styles (0: cautious, 1: normal, 2: aggressive)

    car_stresses = zeros(num_cars, time_steps);
    driving_styles = zeros(num_cars, time_steps);

    % Base stress from emotion
    switch emotion
        case 'calm'
            base_stress = 0.1;
        case 'neutral'
            base_stress = 0.3;
        case 'stressed'
            base_stress = 0.7;
        case 'angry'
            base_stress = 0.9;
        otherwise
            base_stress = 0.3;
    end

    % Anomalies increase stress if nearby (simplified)
    anomaly_stress = size(anomalies, 1) * 0.1;

    for t = 1:time_steps
        for c = 1:num_cars
            stress = base_stress + anomaly_stress + 0.1 * randn();  % Add noise
            stress = max(0, min(1, stress));  % Clamp to [0,1]

            car_stresses(c, t) = stress;

            % Driving style based on stress
            if stress < 0.3
                style = 0;  % Cautious
            elseif stress < 0.7
                style = 1;  % Normal
            else
                style = 2;  % Aggressive
            end
            driving_styles(c, t) = style;
        end
    end
end
