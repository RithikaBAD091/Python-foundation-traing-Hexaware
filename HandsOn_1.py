# Hands-on 1: Find a learner using the learner ID

learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"}
]

def get_learner_by_id(learner_records, target_id):
    for learner in learner_records:
        learner_id = learner.get("id")
        if learner_id == target_id:
            return learner

    return None


print(get_learner_by_id(learners, 103))
print(get_learner_by_id(learners, 105))
