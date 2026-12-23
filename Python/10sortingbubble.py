scores = [8,9,3,4,5,6,7,4,6,5]
def bubble_sort(arr):
    n = len(arr)
    for i in range(n):
        swapped = False
        for j in range(0, n-i-1):
            if arr[j] > arr[j+1]:
                arr[j], arr[j+1] = arr[j+1], arr[j]
                swapped = True
        if not swapped:
            break

    return arr

numbers=[8,3,1,7,4]
print("Sorted: ", bubble_sort(numbers))
