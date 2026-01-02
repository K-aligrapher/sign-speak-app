from dataclasses import dataclass

@dataclass
class LandmarkConfig:
    static_image_mode = False
    model_complexity = 1
    min_detection_confidence = 0.5
    min_tracking_confidence = 0.5

    # Pose: left shoulder, right shoulder, left elbow, right elbow
    pose_indices = [11, 12, 13, 14]
    hand_indices = list(range(21))
    num_landmarks = 46


@dataclass
class DataConfig:
    gaussian_sigma = 1.0
    min_src_len = 10
    max_src_len = 300
    train_ratio = 0.8
    val_ratio = 0.1


landmark_config = LandmarkConfig()
data_config = DataConfig()
