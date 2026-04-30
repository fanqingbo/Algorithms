def mergeTwoLists(l1, l2):
    dummy = ListNode() # 虚拟头
    cur = dummy        # 工作指针
    # 两个链表都不为空时循环
    while l1 and l2:
        # 选值小的接入
        if l1.val < l2.val:
            cur.next = l1
            l1 = l1.next
        else:
            cur.next = l2
            l2 = l2.next
        cur = cur.next # 工作指针后移
    # 把剩余没遍历完的直接接上
    cur.next = l1 if l1 else l2
    return dummy.next