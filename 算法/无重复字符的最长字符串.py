#题目： 给定一个字符串，请你找出其中不含有重复字符的 最长子串 的长度
#。解法： 使用滑动窗口。用一个哈希表记录字符最后出现的位置。
#当遇到重复字符时，左指针 left 跳到重复字符上次出现位置的下一个。复杂度： 时间 $O(N)$，空间 $O(min(M, N))$，M 为字符集大小。
# 无重复字符的最长字符串
def lengthOfLongestSubstring(s: str) -> int:
    char_map = {}  # 记录字符：索引
    left = 0
    max_len = 0

    for right in range(len(s)):
        # 如果当前字符在哈希表中，且在当前窗口内
        if s[right] in char_map and char_map[s[right]] >= left:
            left = char_map[s[right]] + 1

        char_map[s[right]] = right
        max_len = max(max_len, right - left + 1)

    return max_len