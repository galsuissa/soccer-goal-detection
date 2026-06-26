% preprocess_image.m
function hsvImage = preprocess_image(image)
    % Convert the image to HSV color space for easier detection of colors
    hsvImage = rgb2hsv(image);
end
