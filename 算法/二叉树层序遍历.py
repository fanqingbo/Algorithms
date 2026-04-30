from collections import deque

def levelOrder(root):
    # 空树直接返回空列表
    if not root:
        return []
    res = []
    # 队列初始化，加入根节点
    q = deque([root])
    # 队列不为空就逐层遍历
    while q:
        # 保存当前层节点值
        level = []
        # 遍历当前层所有节点
        for _ in range(len(q)):
            # 队首出队
            node = q.popleft()
            level.append(node.val)
            # 左孩子入队
            if node.left:
                q.append(node.left)
            # 右孩子入队
            if node.right:
                q.append(node.right)
        # 当前层加入结果
        res.append(level)
    return res