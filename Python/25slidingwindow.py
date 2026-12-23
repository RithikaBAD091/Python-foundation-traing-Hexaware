#Find the maximum attendance total over any three consecutive days.

attendance = [20, 18, 22, 19, 21, 25, 23]

window_size = 3
maximum = 0

for i in range(len(attendance) - window_size + 1):
    total = 0

    for j in range(i, i + window_size):
        total = total + attendance[j]

    if total > maximum:
        maximum = total

print("Maximum attendance:", maximum)


# Calculate the average of every three consecutive scores.


scores = [70, 80, 90, 60, 85, 95]

window_size = 3
averages = []

for i in range(len(scores) - window_size + 1):
    total = 0

    for j in range(i, i + window_size):
        total = total + scores[j]

    average = total / window_size
    averages.append(round(average, 2))

print(averages)

#Find the longest consecutive attendance streak.

attendance = [1, 1, 0, 1, 1, 1, 0, 1]

current_streak = 0
maximum_streak = 0

for day in attendance:

    if day == 1:
        current_streak = current_streak + 1

    else:
        current_streak = 0

    if current_streak > maximum_streak:
        maximum_streak = current_streak

print("Longest attendance streak:", maximum_streak)

