from multi_image_inference import detect_all_images
from scoring import calculate_cleanliness_multi
from tasks import generate_tasks_multi

images = {
    "floor": "test_images/floor.jpg",
    "urinal": "test_images/urinal.jpg",
    "toilet": "test_images/toilet.jpg",
    "basin": "test_images/basin.jpg",
    "other": "test_images/other.jpg"
}

all_classes, category_wise = detect_all_images(images)

score = calculate_cleanliness_multi(category_wise)
tasks = generate_tasks_multi(category_wise)

print("\nCategory-wise detection:\n", category_wise)
print("\nOverall classes:", all_classes)
print("\nCleanliness Score:", score)
print("\nTasks:")
for t in tasks:
    print(t)