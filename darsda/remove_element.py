def remove_element(nums:list[int], val: int) -> list[int]:
    num = []
    for i in nums:
        if nums[i] != val:
            num.append(i)
    return num

nums = [1,1,2]
val = 1
print(remove_element(nums,val))