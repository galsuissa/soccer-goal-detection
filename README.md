# Soccer Goal Detection using Image Processing

A MATLAB-based image processing system that automatically determines whether a soccer ball has fully crossed the goal line from a single image.

## Overview

This project was developed as part of a Digital Image Processing course during my B.Sc. in Computer Science.

The system analyzes soccer field images to detect the goal line, goal boundaries, and the ball, then applies geometric decision logic to determine whether a goal has been scored.

## Features

- Image preprocessing
- HSV color segmentation
- Canny edge detection
- Hough Transform for goal line detection
- Goal boundary detection
- Ball detection
- Geometric decision-making (Goal / No Goal)

## Technologies

- MATLAB
- Image Processing Toolbox

## Project Structure

```
soccer-goal-detection/
│
├── src/
│   ├── main_goal_detection.m
│   ├── preprocess_image.m
│   ├── detect_goal_line.m
│   ├── detect_boundaries.m
│   ├── detect_ball.m
│   └── make_decision.m
│
├── images/
│   ├── image1.jpeg
│   ├── image2.jpeg
│   ├── ...
│
└── README.md
```

## Processing Pipeline

1. Load the input image.
2. Preprocess the image.
3. Detect the goal line.
4. Detect the goal boundaries.
5. Detect the soccer ball.
6. Determine whether the ball fully crossed the goal line.
7. Display the final result.

## How to Run

Open MATLAB and run:

```matlab
main_goal_detection
```

The program processes the provided test images and determines whether a goal has been scored.

## Future Improvements

- Improve robustness under varying lighting conditions.
- Handle partial occlusions of the ball or goal line.
- Support multiple camera angles.
- Integrate machine learning or deep learning for object detection.

