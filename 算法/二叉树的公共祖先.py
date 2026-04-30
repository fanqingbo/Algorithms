def lowestCommonAncestor(root, p, q):
    # 递归终止：节点为空 或 等于p/q
    if not root or root == p or root == q:
        return root
    # 递归找左子树
    left = lowestCommonAncestor(root.left, p, q)
    # 递归找右子树
    right = lowestCommonAncestor(root.right, p, q)
    # 左右都找到，当前节点就是公共祖先
    if left and right:
        return root
    # 哪边不为空返回哪边
    return left if left else right