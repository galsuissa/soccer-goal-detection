% make_decision.m
function make_decision(ballCentroid, ballBoundingBox, goal_line, boundary_lines, image)
    % Create a polygon representing the goal area if both goal line and boundaries are detected
    if ~isempty(goal_line) && ~isempty(boundary_lines)
        % Create a polygon that represents the goal area
        goal_area_x = [goal_line(:,1); flip(boundary_lines(:,1))];
        goal_area_y = [goal_line(:,2); flip(boundary_lines(:,2))];
    end

    % Check if the ball's centroid is within the goal area polygon
    if ~isempty(ballCentroid) && exist('goal_area_x', 'var') && exist('goal_area_y', 'var')
        inGoalArea = inpolygon(ballCentroid(1), ballCentroid(2), goal_area_x, goal_area_y);

        if inGoalArea
            disp('Goal!')
        else
            disp('No Goal!')
        end
    else
        disp('Ball, goal line, or boundary lines not detected.')
    end

    % Display graphical result of ball detection
    figure, imshow(image), hold on
    rectangle('Position', ballBoundingBox, 'EdgeColor', 'red', 'LineWidth', 2);
    title('Ball and Goal Area Detection');
end
