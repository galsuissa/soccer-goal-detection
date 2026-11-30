# ⚽ Soccer Goal Detection – Image Processing in MATLAB

Decides from a **single image** whether a soccer ball has **fully crossed the goal line**. It uses classical image processing only: color segmentation, edge detection and the Hough Transform. There is no machine learning and no special hardware.

<p align="center">
  <img src="docs/images/input_example.jpeg" width="260" alt="Input image">
  &nbsp;&nbsp;➜&nbsp;&nbsp;
  <img src="docs/images/result_detected_ball.jpeg" width="260" alt="Detected ball">
</p>

> Developed as the final project of the *Digital Image Processing* course, B.Sc. in Computer Science.

---

## The Problem

Deciding whether the ball crossed the goal line completely can decide a match, and from the referee's angle it is easy to get wrong. Professional goal-line technology uses multiple high-speed cameras. This project asks how far you can get with **one ordinary photo** and classical image-processing techniques.

## How It Works

| # | Stage | Technique | Output |
|---|-------|-----------|--------|
| 1 | Preprocessing | Resize, noise reduction, RGB → HSV (`rgb2hsv`) | <img src="docs/images/step1_hsv.jpeg" width="140"> |
| 2 | Goal line detection | HSV thresholding → binary mask → Canny edges → Hough Transform | <img src="docs/images/step2_goal_line_mask.jpeg" width="140"> |
| 3 | Goal boundary detection | Same pipeline, tuned for the dark goal frame | <img src="docs/images/step3_goal_boundaries.jpeg" width="140"> |
| 4 | Ball detection | Grayscale → brightness mask → `regionprops` (largest bright region) | <img src="docs/images/step4_ball_mask.jpeg" width="140"> |
| 5 | Decision | Build a goal-area polygon from the detected lines and test the ball centroid with `inpolygon` | <img src="docs/images/step5_goal_area_decision.jpeg" width="140"> |

**Why HSV?** HSV keeps hue separate from brightness, so isolating a specific color (here, the light-blue goal line) is much more robust than thresholding RGB values directly.

**Why the Hough Transform?** It maps edge pixels to a parameter space where straight lines show up as peaks. That makes it reliable for finding the goal line even when the edge map is noisy.

## Project Structure

```
soccer-goal-detection/
├── src/
│   ├── main_goal_detection.m   # Entry point
│   ├── preprocess_image.m      # Resize, denoise, RGB→HSV
│   ├── detect_goal_line.m      # Color mask + Canny + Hough
│   ├── detect_boundaries.m     # Goal frame detection
│   ├── detect_ball.m           # Brightness mask + regionprops
│   └── make_decision.m         # Goal-area polygon + inpolygon
├── images/                     # Test images (goal / no goal, several angles)
├── docs/images/                # Figures used in this README
└── README.md
```

## How to Run

Requirements: MATLAB with the **Image Processing Toolbox**.

```matlab
cd soccer-goal-detection
addpath('src', 'images')
main_goal_detection
```

To test a different image, change the file name in `main_goal_detection.m`:

```matlab
image = imread('image2.jpeg');   % image1.jpeg ... image7.jpeg
```

The script prints `Goal!` or `No Goal!` and shows the image with the detected ball marked.

## Results

<!-- TODO: run all 7 test images and fill in the real results -->

| Image | Scenario | Expected | Detected |
|-------|----------|----------|----------|
| image1.jpeg | Front view | … | … |
| image2.jpeg | … | … | … |
| … | … | … | … |

## Limitations & Future Work

- **Lighting:** Fixed color thresholds can fail under strong shadows or overexposure. *Next step:* adaptive or dynamic thresholds.
- **Occlusion:** A player or object partly covering the ball or the line can cause a wrong decision. *Next step:* combine several camera angles, or use learned object detection.
- **Edge cases:** When the ball is very close to the line, accuracy depends on image resolution. *Next step:* sub-pixel edge localization.
- **Ball detection assumption:** The ball is assumed to be the largest bright region in the image. *Next step:* add a circularity check (`regionprops` `Circularity`) or `imfindcircles`.
- **Decision rule:** The decision currently tests the ball **centroid**. A stricter rule would require the whole ball (its full bounding circle) to be inside the goal area, which matches the actual soccer rule.

## Tech

MATLAB · Image Processing Toolbox · HSV segmentation · Canny · Hough Transform · Morphology · `regionprops` · `inpolygon`
