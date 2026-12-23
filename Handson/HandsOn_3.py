# Hands-on 3: Find repeated learner-course enrollment pairs

enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java")
]

def get_duplicate_enrollments(enrollment_records):
    checked_pairs = set()
    duplicate_pairs = []

    for pair in enrollment_records:
        if pair in checked_pairs:
            if pair not in duplicate_pairs:
                duplicate_pairs.append(pair)
        else:
            checked_pairs.add(pair)

    return duplicate_pairs


print(get_duplicate_enrollments(enrollments))
