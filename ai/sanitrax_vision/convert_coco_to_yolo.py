import os
import json
from pathlib import Path
from shutil import copyfile

# ========= PATHS =========
BASE_DIR = Path(__file__).resolve().parent
COCO_JSON = BASE_DIR / "annotations.coco.json"
IMAGE_SRC = BASE_DIR / "dataset"

IMAGE_DST = BASE_DIR / "images/train"
LABEL_DST = BASE_DIR / "labels/train"

IMAGE_DST.mkdir(parents=True, exist_ok=True)
LABEL_DST.mkdir(parents=True, exist_ok=True)

# ========= LOAD JSON =========
with open(COCO_JSON, "r") as f:
    coco = json.load(f)

images = {img["id"]: img for img in coco["images"]}
annotations = coco["annotations"]
categories = coco["categories"]

# Map category_id -> class_index (YOLO expects 0-indexed)
cat_id_to_index = {cat["id"]: i for i, cat in enumerate(categories)}

print("Classes:")
for cat in categories:
    print(cat["id"], "->", cat["name"])

# ========= GROUP ANNOTATIONS BY IMAGE =========
ann_by_image = {}
for ann in annotations:
    img_id = ann["image_id"]
    ann_by_image.setdefault(img_id, []).append(ann)

# ========= PROCESS =========
for img_id, img_data in images.items():
    file_name = img_data["file_name"]
    width = img_data["width"]
    height = img_data["height"]

    src_img_path = IMAGE_SRC / file_name
    dst_img_path = IMAGE_DST / file_name

    if not src_img_path.exists():
        continue

    # Copy image
    copyfile(src_img_path, dst_img_path)

    # Create label file
    label_file = LABEL_DST / (Path(file_name).stem + ".txt")

    with open(label_file, "w") as f:
        anns = ann_by_image.get(img_id, [])

        for ann in anns:
            cat_id = ann["category_id"]
            cls = cat_id_to_index[cat_id]

            x, y, w, h = ann["bbox"]

            # 🔥 FIX HERE
            x = float(x)
            y = float(y)
            w = float(w)
            h = float(h)

            # Convert to YOLO format
            x_center = (x + w / 2) / width
            y_center = (y + h / 2) / height
            w_norm = w / width
            h_norm = h / height

            f.write(f"{cls} {x_center} {y_center} {w_norm} {h_norm}\n")


print("✅ Conversion completed!")