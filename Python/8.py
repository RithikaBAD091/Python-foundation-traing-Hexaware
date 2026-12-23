def linear_search(arr, target):
    for i in range(len(arr)):
        if arr[i] == target:
            return i
    return -1

numbers = [2, 7, 11, 15, 20]
target = 11
result = linear_search(numbers, target)
if result  != -1:
    print("element found at index:", result)
else:
    print("element not found")