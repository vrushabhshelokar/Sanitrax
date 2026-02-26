def urgency_to_priority(urgency):
    mapping = {
        "CRITICAL": 4,
        "HIGH": 3,
        "MEDIUM": 2,
        "LOW": 1
    }
    return mapping.get(urgency, 1)


def assign_task(toilet_id, ward_id, urgency, cleaners):

    """
    cleaners = list of dict:
    [
        {"id": "c1", "wardId": "w1", "activeTasks": 2},
        {"id": "c2", "wardId": "w1", "activeTasks": 1},
        {"id": "c3", "wardId": "w1", "activeTasks": 0}
    ]
    """

    # Step 1 — filter cleaners of ward
    ward_cleaners = [c for c in cleaners if c["wardId"] == ward_id]

    # Step 2 — choose least busy cleaner
    selected = min(ward_cleaners, key=lambda c: c["activeTasks"])

    # Step 3 — assign priority
    priority = urgency_to_priority(urgency)

    return {
        "toiletId": toilet_id,
        "assignedCleanerId": selected["id"],
        "priorityScore": priority,
        "status": "pending"
    }

cleaners = [
    {"id": "c1", "wardId": "w1", "activeTasks": 2},
    {"id": "c2", "wardId": "w1", "activeTasks": 1},
    {"id": "c3", "wardId": "w1", "activeTasks": 0}
]

task = assign_task(
    toilet_id="t101",
    ward_id="w1",
    urgency="HIGH",
    cleaners=cleaners
)

print(task)