import math

def normalize_inputs(temp, humidity, air_quality, water_level, usage, cleanliness):
    temp_n = max(0, min(1, (temp - 20) / 20))
    humidity_n = max(0, min(1, (humidity - 30) / 60))
    air_n = max(0, min(1, air_quality / 1000))
    water_n = 1 - (water_level / 100)
    usage_n = min(1, usage / 20)
    clean_n = 1 - (cleanliness / 100)

    return temp_n, humidity_n, air_n, water_n, usage_n, clean_n


def predict_cleaning_time(temp, humidity, air_quality, water_level, usage, cleanliness_score):

    temp_n, hum_n, air_n, water_n, usage_n, clean_n = normalize_inputs(
        temp, humidity, air_quality, water_level, usage, cleanliness_score
    )

    growth_rate = (
        0.35 * usage_n +
        0.15 * hum_n +
        0.15 * air_n +
        0.10 * water_n +
        0.10 * temp_n +
        0.15 * clean_n
    )

    target_dirty_score = 40

    if growth_rate < 0.05:
        return 120, "LOW"

    # Strong dampening
    effective_growth = growth_rate ** 0.3

    # Scaled realistic time
    time_to_clean = ((cleanliness_score - target_dirty_score) / effective_growth) * 1.2

    # Base realistic buffer
    time_to_clean += 20

    # boundaries
    if time_to_clean < 0:
        return 0, "CRITICAL"

    # urgency classification
    if time_to_clean < 15:
        urgency = "CRITICAL"
    elif time_to_clean < 40:
        urgency = "HIGH"
    elif time_to_clean < 80:
        urgency = "MEDIUM"
    else:
        urgency = "LOW"

    return round(time_to_clean, 1), urgency


time, urgency = predict_cleaning_time(
    temp=34,
    humidity=70,
    air_quality=400,
    water_level=40,
    usage=12,
    cleanliness_score=35
)

print(time, urgency)