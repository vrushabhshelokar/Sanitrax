TASK_MAP = {
    "dirty_floor": ("Clean and dry floor", "HIGH"),
    "dirty_indian": ("Clean indian toilet pan", "HIGH"),
    "dirty_western": ("Clean western toilet seat", "HIGH"),
    "dirty_urinal": ("Clean urinal & flush", "HIGH"),
    "dirty_basin": ("Clean wash basin", "MEDIUM"),
    "garbage": ("Remove garbage", "MEDIUM"),
    "damage": ("Report structural damage", "LOW")
}

PRIORITY_ORDER = {"HIGH": 0, "MEDIUM": 1, "LOW": 2}

def generate_tasks_multi(category_wise):
    tasks = []
    seen_tasks = set()

    for category, classes in category_wise.items():
        for cls in classes:
            if cls in TASK_MAP:
                task_name, priority = TASK_MAP[cls]

                # ✅ Avoid duplicates
                key = (task_name, category)

                if key not in seen_tasks:
                    tasks.append({
                        "task": task_name,
                        "priority": priority,
                        "category": category
                    })
                    seen_tasks.add(key)

    tasks.sort(key=lambda x: PRIORITY_ORDER[x["priority"]])
    return tasks