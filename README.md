# EmotionAutoCity - Brain_Simulation Module

This module combines two simulators:

- **SynaptoSim**: A brainwave synchronization simulator where people nodes change synchronization based on cooperation and emotion.
- **AutoConscious**: An emotion-aware car simulator where vehicles update a "stress" variable based on nearby human emotions and environmental anomalies, adapting their driving style accordingly.

## Features

- **Heuristic Emotion Detection**: Detects emotions from either a short speech audio file or typed text converted to a handwriting-like image.
  - Audio features: energy, pitch, tempo.
  - Handwriting features: stroke density, edge activity, slant proxies.
  - Emotion categories: calm, neutral, stressed, angry.
- **Runtime Speech Recording**: Records user speech, prompts for transcription input, confirmation, and editing.
- **Simulation Integration**: Feeds detected emotion into both SynaptoSim and AutoConscious simulators.
- **Visualization**: Displays synchronization levels, people brainwave phases, car stress levels, and driving styles.

## Folder Structure

```
Brain_Simulation/
├── main.m                  % Main script to run the combined simulation
├── emotion_detect.m        % Emotion detection from audio or handwriting image
├── synaptosim.m            % Brainwave synchronization simulator
├── autoconscious.m         % Emotion-aware car simulator
├── visualize_all.m         % Visualization of simulation results
├── map_emotion_to_params.m % Maps emotions to simulation parameters
├── helpers/
│   ├── readme.txt          % Instructions for helper files
│   ├── audio_sample.wav    % Sample speech audio file (optional)
│   └── handwriting_sample.jpg % Sample handwriting image (optional)
└── data/
    └── anomalies.csv       % Road anomalies data (lat, lon, type)
```

## Usage

1. Open MATLAB R2014 or compatible version.
2. Place any sample audio or handwriting image files in the `helpers/` folder if you want to use them.
3. Run `main.m`.
4. Select the input type for emotion detection:
   - Record Speech: Record your voice, then enter and confirm transcription.
   - Use Audio File: Use a pre-existing audio file in `helpers/audio_sample.wav`.
   - Simulate Handwriting from Text: Type text which is converted to an image for emotion detection.
5. The system will detect emotion heuristically and run the SynaptoSim and AutoConscious simulations.
6. Visualization plots will display the results.

## Requirements

- MATLAB R2014 compatible (no App Designer or newer toolboxes required).
- Basic MATLAB toolboxes for audio and image processing.

## Contact

- Email: as3061693@gmail.com
- Phone: +91 7068378758
- GitHub: [https://github.com/Shadow-linux-png](https://github.com/Shadow-linux-png)

## License

This project is open source and free to use for research and prototyping purposes.

---

Feel free to contribute or raise issues on the GitHub repository: https://github.com/Shadow-linux-png/EmotionAutoCity.git
