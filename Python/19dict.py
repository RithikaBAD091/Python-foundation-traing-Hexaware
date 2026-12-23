"""
learners={
    101: "Rithu",
    102: "Ram",
    103: "Ravi",                                                                                                                                     
}

print(learners.get(102))

enrolled_id = {101, 102, 103}
enrolled_id.add(104)

print(enrolled_id)
print(104 in enrolled_id)

"""

"""
import time
learner_dict={i: f"Learner-{i}" for i in range(100000)}
start=time.perf_counter()
learner_dict.get(99999)
end=time.perf_counter()
print("Lookup time:", end-start)
"""


# 1. Create a dictionary for learners
learners = {
    101: "Arun",
    102: "Priya",
    103: "Kumar"
}

print("Learners:", learners)


# 2. Search by learner ID
learner_id = 102

if learner_id in learners:
    print("Learner found:", learners[learner_id])
else:
    print("Learner not found")


# 3. Update a learner's name
learners[102] = "Divya"

print("Updated learners:", learners)


# 4. Use a set to identify duplicate learner IDs
learner_ids = [101, 102, 103, 102, 104, 101]

unique_ids = set()
duplicate_ids = set()

for learner_id in learner_ids:
    if learner_id in unique_ids:
        duplicate_ids.add(learner_id)
    else:
        unique_ids.add(learner_id)

print("Duplicate learner IDs:", duplicate_ids)
