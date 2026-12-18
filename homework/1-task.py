def majority_element(nums:list) -> int:
    if not nums:
        return -1
    cnt = {}
    for i in nums:
        if i in cnt:
            cnt[i] += 1
        else: 
            cnt[i] = 1

    max_cnt = 0
    num = None

    for i in nums:
        if cnt[i] > max_cnt:
            max_cnt = cnt[i]
            num = i
    return num

nums = [5,5,8,9,9,9]
print(majority_element(nums))
