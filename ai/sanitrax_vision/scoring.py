CATEGORY_WEIGHT = {
    "floor": 1.2,
    "toilet": 1.5,
    "urinal": 1.3,
    "basin": 1.0,
    "other": 0.7
}

PENALTY = {
    "dirty_floor": 20,
    "dirty_indian": 25,
    "dirty_urinal": 20,
    "dirty_western": 25,
    "dirty_basin": 15,
    "garbage": 10,
    "damage": 5
}

# ✅ NEW: Clean bonus
CLEAN_BONUS = {
    "clean_basin": 5,
    "clean_indian": 8,
    "clean_urinal": 6,
    "clean_western": 8
}

def calculate_cleanliness_multi(category_wise):
    total_penalty = 0
    total_bonus = 0

    for category, classes in category_wise.items():
        weight = CATEGORY_WEIGHT.get(category, 1)

        for cls in classes:
            total_penalty += PENALTY.get(cls, 0) * weight
            total_bonus += CLEAN_BONUS.get(cls, 0)

    score = 100 - total_penalty + total_bonus

    return max(0, min(100, int(score)))