def merge(left,right):
    result = [] 
    i = 0
    j = 0
    while i < len(left) and j < len(right):
        if left[i] <= right[j]:
            result.append(left[i:])
            i+=1
        else:
            result.append(right[j])
            j+=1
    result += left[i:]
    result += right[j:]
    return result
numbers = [8, 3, 1, 7, 4]
print("Sorted: ", merge_sort(numbers))