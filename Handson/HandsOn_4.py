# Hands-on 4: Calculate cumulative attendance day by day

daily_attendance = [20, 18, 22, 19, 21]

def calculate_running_total(attendance_values):
    cumulative_values = []
    attendance_sum = 0

    for daily_count in attendance_values:
        attendance_sum = attendance_sum + daily_count
        cumulative_values.append(attendance_sum)

    return cumulative_values


print(calculate_running_total(daily_attendance))
