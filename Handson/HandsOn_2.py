# Hands-on 2: Arrange learners by score from highest to lowest

learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85}
]

def arrange_by_score(learner_records):
    sorted_records = learner_records.copy()
    total_learners = len(sorted_records)

    for pass_number in range(total_learners - 1):
        has_changed = False

        for position in range(total_learners - 1 - pass_number):
            current_score = sorted_records[position]["score"]
            next_score = sorted_records[position + 1]["score"]

            if current_score < next_score:
                sorted_records[position], sorted_records[position + 1] = (
                    sorted_records[position + 1],
                    sorted_records[position]
                )
                has_changed = True

        if not has_changed:
            break

    return sorted_records


ranked_learners = arrange_by_score(learners)

for learner in ranked_learners:
    print(learner["name"], "-", learner["score"])
