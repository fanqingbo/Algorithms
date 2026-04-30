def lengthOfLIS(nums):
    n = len(nums)
    # dp[i]：以第i个元素结尾的最长递增子序列长度
    dp = [1] * n
    # 遍历每个位置
    for i in range(n):
        # 遍历i前面所有位置
        for j in range(i):
            # 当前数比前面大，可以拼接
            if nums[i] > nums[j]:
                dp[i] = max(dp[i], dp[j] + 1)
    # 整个dp数组最大值就是答案
    return max(dp)