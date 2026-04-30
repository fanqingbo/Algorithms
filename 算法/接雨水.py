def trap(height):
    if not height:
        return 0
    # 左右双指针
    l, r = 0, len(height)-1
    # 左右两边当前最大高度
    left_max = right_max = res = 0
    while l < r:
        if height[l] < height[r]:
            # 左边矮，看左边能否蓄水
            if height[l] >= left_max:
                # 更新左边最大高度
                left_max = height[l]
            else:
                # 可以蓄水，累加水量
                res += left_max - height[l]
            l += 1
        else:
            # 右边矮，看右边能否蓄水
            if height[r] >= right_max:
                right_max = height[r]
            else:
                res += right_max - height[r]
            r -= 1
    return res