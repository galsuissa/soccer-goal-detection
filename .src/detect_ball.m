% detect_ball.m
function [ballCentroid, ballBoundingBox] = detect_ball(image)
    % Convert the image to grayscale
    grayImage = rgb2gray(image);

    % Detect bright color (white ball)
    ballMask = (grayImage > 200);

    % Find ball properties
    ballStats = regionprops(ballMask, 'Centroid', 'BoundingBox', 'Area');

    % Identify the ball based on the largest area
    ballArea = 0;
    ballCentroid = [];
    ballBoundingBox = [];
    for i = 1:length(ballStats)
        if ballStats(i).Area > ballArea
            ballArea = ballStats(i).Area;
            ballCentroid = ballStats(i).Centroid;
            ballBoundingBox = ballStats(i).BoundingBox;
        end
    end
end
