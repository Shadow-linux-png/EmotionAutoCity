function params = map_emotion_to_params(emotion)
    % map_emotion_to_params: Map emotion to parameters for simulators
    % emotion: 'calm', 'neutral', 'stressed', 'angry'
    % params: struct with parameters

    switch emotion
        case 'calm'
            params.sync_coupling = 0.1;
            params.car_base_stress = 0.1;
        case 'neutral'
            params.sync_coupling = 0.05;
            params.car_base_stress = 0.3;
        case 'stressed'
            params.sync_coupling = 0.02;
            params.car_base_stress = 0.7;
        case 'angry'
            params.sync_coupling = 0.01;
            params.car_base_stress = 0.9;
        otherwise
            params.sync_coupling = 0.05;
            params.car_base_stress = 0.3;
    end
end
