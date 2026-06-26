% main_goal_detection.m

close all;
clc;
clear all;

% Read the image
image = imread('image5.jpeg');

% Call the preprocessing function
hsvImage = preprocess_image(image);

% Call the goal line detection function
[goal_line, goalEdges] = detect_goal_line(hsvImage);

% Call the boundary detection function
[boundary_lines, boundaryEdges] = detect_boundaries(hsvImage);

% Call the ball detection function
[ballCentroid, ballBoundingBox] = detect_ball(image);

% Call the decision-making function
make_decision(ballCentroid, ballBoundingBox, goal_line, boundary_lines, image);
