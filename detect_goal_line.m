% detect_goal_line.m
function [goal_line, goalEdges] = detect_goal_line(hsvImage)
    % Define thresholds for detecting light blue color (goal line)
    lowerBlue = [0.5, 0.2, 0.2];
    upperBlue = [0.7, 1, 1];

    % Create a mask that contains all the pixels with light blue color
    blueMask = (hsvImage(:,:,1) >= lowerBlue(1) & hsvImage(:,:,1) <= upperBlue(1)) & ...
               (hsvImage(:,:,2) >= lowerBlue(2) & hsvImage(:,:,2) <= upperBlue(2)) & ...
               (hsvImage(:,:,3) >= lowerBlue(3) & hsvImage(:,:,3) <= upperBlue(3));

    % Detect edges for the light blue line
    goalEdges = edge(blueMask, 'Canny');

    % Hough Transform to detect lines
    [H, T, R] = hough(goalEdges);
    peaks = houghpeaks(H, 5);
    lines = houghlines(goalEdges, T, R, peaks, 'FillGap', 5, 'MinLength', 7);

    % Collect coordinates of the detected light blue goal line
    goal_line = [];
    for k = 1:length(lines)
        xy = [lines(k).point1; lines(k).point2];
        goal_line = [goal_line; xy];
    end
end
