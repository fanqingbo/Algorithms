def count_occurrences(nums, target):
    def find_bound(is_left):
        left, right = 0, len(nums) - 1
        res = -1
        while left <= right:
            mid = (left + right) // 2
            if nums[mid] < target:
                left = mid + 1
            elif nums[mid] > target:
                right = mid - 1
            else:
                res = mid
                if is_left:
                    right = mid - 1  # 继续向左找
                else:
                    left = mid + 1  # 继续向右找
        return res

    left_idx = find_bound(True)
    if left_idx == -1:
        return 0

    right_idx = find_bound(False)
    return right_idx - left_idx + 1


# 测试
nums = [1, 2, 2, 2, 3, 4]
print(count_occurrences(nums, 2))  # 输出: 3