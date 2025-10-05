function [sync_levels, people_states] = synaptosim(num_people, emotion, time_steps)
    % synaptosim: Simulate brainwave synchronization in a population
    % num_people: number of people nodes
    % emotion: current emotion ('calm', 'neutral', 'stressed', 'angry')
    % time_steps: number of simulation steps
    % sync_levels: array of synchronization levels over time
    % people_states: matrix of people states (phases) over time

    % Initialize people as oscillators with random phases
    phases = 2 * pi * rand(num_people, 1);
    omega = 2 * pi * 0.1;  % Base frequency

    % Adjust coupling strength based on emotion
    switch emotion
        case 'calm'
            coupling = 0.1;
        case 'neutral'
            coupling = 0.05;
        case 'stressed'
            coupling = 0.02;
        case 'angry'
            coupling = 0.01;
        otherwise
            coupling = 0.05;
    end

    sync_levels = zeros(time_steps, 1);
    people_states = zeros(num_people, time_steps);

    for t = 1:time_steps
        % Update phases with Kuramoto model
        mean_phase = mean(exp(1i * phases));
        dphases = omega + coupling * sin(angle(mean_phase) - phases);
        phases = phases + dphases * 0.01;  % Time step

        % Compute synchronization level (order parameter)
        sync_levels(t) = abs(mean(exp(1i * phases)));

        people_states(:, t) = phases;
    end
end
