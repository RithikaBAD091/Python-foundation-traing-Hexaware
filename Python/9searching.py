def binary_search(arr, target):
    low = 0
    high = len(arr) - 1
    while low <= high:
        mid = (low + high) // 2
        if arr[mid] == target:
            return mid
        elif arr[mid] < target:
            low = mid + 1
        else:
            high = mid - 1
    return -1
numbers = [2, 7, 11, 15, 20]
target = 15
result = binary_search(numbers, target)
if result != -1:
    print("element found at index:", result)
else:
    print("element not found")
        
         