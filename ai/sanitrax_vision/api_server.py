from fastapi import FastAPI, UploadFile, File
from typing import List
import shutil
import os
from pathlib import Path

from multi_image_inference import detect_all_images
from scoring import calculate_cleanliness_multi
from tasks import generate_tasks_multi

app = FastAPI()

BASE_DIR = Path(**file**).resolve().parent
UPLOAD_DIR = BASE_DIR / "temp_uploads"
UPLOAD_DIR.mkdir(exist_ok=True)

# -------- HEALTH CHECK --------

@app.get("/")
def home():
return {"message": "Sanitrax Vision API running"}

# -------- MAIN INFERENCE API --------

@app.post("/analyze")
async def analyze(
floor: UploadFile = File(None),
urinal: UploadFile = File(None),
toilet: UploadFile = File(None),
basin: UploadFile = File(None),
other: UploadFile = File(None)
):
image_dict = {}

```
async def save_file(file, name):
    if file is None:
        return None
    path = UPLOAD_DIR / f"{name}_{file.filename}"
    with open(path, "wb") as buffer:
        shutil.copyfileobj(file.file, buffer)
    return str(path)

image_dict["floor"] = await save_file(floor, "floor")
image_dict["urinal"] = await save_file(urinal, "urinal")
image_dict["toilet"] = await save_file(toilet, "toilet")
image_dict["basin"] = await save_file(basin, "basin")
image_dict["other"] = await save_file(other, "other")

# Remove None entries
image_dict = {k: v for k, v in image_dict.items() if v is not None}

all_classes, category_wise = detect_all_images(image_dict)

score = calculate_cleanliness_multi(category_wise)
tasks = generate_tasks_multi(category_wise)

return {
    "cleanlinessScore": score,
    "categoryWise": category_wise,
    "allClasses": all_classes,
    "tasks": tasks
}
```
