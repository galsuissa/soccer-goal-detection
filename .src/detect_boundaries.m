% detect_boundaries.m
function [boundary_lines, boundaryEdges] = detect_boundaries(hsvImage)
    % Define thresholds for detecting dark color (goal boundaries)
    lowerDark = [0.55, 0.5, 0.2];
    upperDark = [0.65, 1, 0.7];

    % Create a mask that contains all the pixels with dark blue color
    darkMask = (hsvImage(:,:,1) >= lowerDark(1) & hsvImage(:,:,1) <= upperDark(1)) & ...
               (hsvImage(:,:,2) >= lowerDark(2) & hsvImage(:,:,2) <= upperDark(2)) & ...
               (hsvImage(:,:,3) >= lowerDark(3) & hsvImage(:,:,3) <= upperDark(3));

    % Detect edges for the dark boundaries
    boundaryEdges = edge(darkMask, 'Canny');

    % Hough Transform to detect lines
    [H_dark, T_dark, R_dark] = hough(boundaryEdges);
    peaks_dark = houghpeaks(H_dark, 5);
    lines_dark = houghlines(boundaryEdges, T_dark, R_dark, peaks_dark, 'FillGap', 5, 'MinLength', 7);

    % Collect coordinates of the detected dark blue boundaries
    boundary_lines = [];
    for k = 1:length(lines_dark)
        xy_dark = [lines_dark(k).point1; lines_dark(k).point2];
        boundary_lines = [boundary_lines; xy_dark];
    end
end
