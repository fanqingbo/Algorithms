def isValid(s):
    stack = []
    dic = {')':'(', ']':'[', '}':'{'}
    for c in s:
        if c in dic:
            top = stack.pop() if stack else '#'
            if dic[c] != top:
                return False
        else:
            stack.append(c)
    return not stack