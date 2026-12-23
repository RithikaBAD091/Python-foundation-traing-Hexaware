def selection_sort(arr):
    n = len(arr)
    for i in range(n):
        min_index = i
        for j in range(i+1, n):
            if arr[j] < arr[min_index]:
                min_index = j
        arr[j], arr[min_index] = arr[min_index], arr[i]
    return arr  
numbers = [8, 3, 1, 7, 4]
print("Sorted: ", selection_sort(numbers))