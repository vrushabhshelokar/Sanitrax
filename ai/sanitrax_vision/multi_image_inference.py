from ultralytics import YOLO

model = YOLO("../runs/detect/sanitrax_vision_model5/weights/best.pt")

def detect_classes(image_path):
    results = model(image_path)
    detected = []

    for r in results:
        for box in r.boxes:
            if box.conf[0] > 0.5:
                cls = int(box.cls[0])
                name = model.names[cls]
                detected.append(name)

    return detected


def detect_all_images(image_dict):
    """
    image_dict = {
        "floor": "path",
        "urinal": "path",
        "toilet": "path",
        "basin": "path",
        "other": "path"
    }
    """

    all_detected = []
    category_wise = {}

    for category, path in image_dict.items():
        classes = detect_classes(path)

        # ✅ REMOVE DUPLICATES
        unique_classes = list(set(classes))

        category_wise[category] = unique_classes
        all_detected.extend(unique_classes)

    return all_detected, category_wise