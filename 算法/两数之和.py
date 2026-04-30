def twoSum(nums, target):
    # 哈希表：key存数组值，value存下标
    hashmap = {}
    # 遍历数组，同时拿到下标和数值
    for idx, num in enumerate(nums):
        # 找需要的另一半数
        if target - num in hashmap:
            # 找到就返回两个下标
            return [hashmap[target - num], idx]
        # 没找到，把当前数和下标存入哈希
        hashmap[num] = idx
    # 无解返回空
    return []