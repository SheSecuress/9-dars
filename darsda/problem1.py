def majority_element(nums:list) -> int:
    if not nums:
        return -1
    lst = {}
    for i in nums:
        lst[i] = nums.count(i)
    return max(lst.items(), key=lambda i: i[1])[0]


nums = [2, 2, 1, 1, 1, 2, 2]
print(majority_element(nums))