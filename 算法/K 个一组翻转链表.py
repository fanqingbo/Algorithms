def reverseKGroup(head, k):
    cur = head
    for _ in range(k):  # 检查剩余长度是否够 K
        if not cur: return head
        cur = cur.next

    # 翻转当前 K 个节点
    pre, cur = None, head
    for _ in range(k):
        nxt = cur.next
        cur.next = pre
        pre = cur
        cur = nxt

    # 递归连接后续部分
    head.next = reverseKGroup(cur, k)
    return pre