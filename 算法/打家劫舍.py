def rob(nums):
    # 空数组
    if not nums:
        return 0
    # 只有一间房
    if len(nums) == 1:
        return nums[0]
    # pre：i-2位置最大收益
    # cur：i-1位置最大收益
    pre, cur = nums[0], max(nums[0], nums[1])
    # 从第三间房开始遍历
    for i in range(2, len(nums)):
        # 暂存旧的cur
        tmp = cur
        # 选当前房 + i-2  或 不选当前房保留i-1
        cur = max(pre + nums[i], cur)
        # pre后移
        pre = tmp
    return cur