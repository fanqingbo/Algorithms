#1道python算法二叉树（写➕讲原理）
class TreeNode:
    def __init__(self, val=0, left=None, right=None):
        self.val = val
        self.left = left
        self.right = right

# 手动构建一个简单的二叉树:
#      1
#     / \
#    2   3
#   /
#  4
root = TreeNode(1)
root.left = TreeNode(2)
root.right = TreeNode(3)
root.left.left = TreeNode(4)


## python 写二叉树 （递归写法0
class BinaryTreeTraversal:
    # 前序遍历 (根-左-右)
    def pre_order(self, root):
        if not root:
            return []
        return [root.val] + self.pre_order(root.left) + self.pre_order(root.right)

    # 中序遍历 (左-根-右) -> 对于二叉搜索树(BST)，中序遍历结果是有序的
    def in_order(self, root):
        if not root:
            return []
        return self.in_order(root.left) + [root.val] + self.in_order(root.right)

    # 后序遍历 (左-右-根)
    def post_order(self, root):
        if not root:
            return []
        return self.post_order(root.left) + self.post_order(root.right) + [root.val]