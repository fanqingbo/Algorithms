def dailyTemperatures(temperatures):
    n = len(temperatures)
    # 结果数组初始全0
    res = [0] * n
    # 单调递减栈，存温度下标
    stack = []
    # 遍历每一天
    for i in range(n):
        # 当前温度 > 栈顶下标温度，说明找到更热的一天
        while stack and temperatures[i] > temperatures[stack[-1]]:
            # 弹出栈顶下标
            idx = stack.pop()
            # 计算间隔天数
            res[idx] = i - idx
        # 当前下标入栈
        stack.append(i)
    return res