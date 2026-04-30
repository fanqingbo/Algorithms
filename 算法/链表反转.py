# 链表节点结构体
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val   # 节点值
        self.next = next  # 指向下一节点

def reverseList(head):
    pre, cur = None, head
    while cur:
        nxt = cur.next
        cur.next = pre
        pre = cur
        cur = nxt
    return pre