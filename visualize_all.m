function visualize_all(sync_levels, people_states, car_stresses, driving_styles, emotion)
    % visualize_all: Visualize results from SynaptoSim and AutoConscious
    % sync_levels: synchronization levels over time
    % people_states: people phases over time
    % car_stresses: car stress levels over time
    % driving_styles: driving styles over time
    % emotion: detected emotion

    figure;

    % Subplot 1: Synchronization level
    subplot(2,2,1);
    plot(sync_levels);
    title(['Brainwave Synchronization - Emotion: ', emotion]);
    xlabel('Time Steps');
    ylabel('Sync Level');

    % Subplot 2: People phases (last few)
    subplot(2,2,2);
    plot(people_states(:, end-10:end)');
    title('People Brainwave Phases');
    xlabel('Time Steps');
    ylabel('Phase');

    % Subplot 3: Car stresses
    subplot(2,2,3);
    plot(mean(car_stresses, 1));
    title('Average Car Stress');
    xlabel('Time Steps');
    ylabel('Stress');

    % Subplot 4: Driving styles
    subplot(2,2,4);
    plot(mean(driving_styles, 1));
    title('Average Driving Style (0:Cautious, 1:Normal, 2:Aggressive)');
    xlabel('Time Steps');
    ylabel('Style');
end
