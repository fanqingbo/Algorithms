class LRUCache:
    # 初始化缓存容量
    def __init__(self, capacity):
        self.cap = capacity   # 最大容量
        self.cache = {}       # 字典存放键值对

    # 获取元素
    def get(self, key):
        # 不存在返回-1
        if key not in self.cache:
            return -1
        # 先删除再重新插入，放到末尾标记为最近使用
        val = self.cache.pop(key)
        self.cache[key] = val
        return val

    # 插入/更新元素
    def put(self, key, value):
        # 已存在先删除
        if key in self.cache:
            self.cache.pop(key)
        # 超过容量，删除最久未使用（字典第一个key）
        elif len(self.cache) >= self.cap:
            self.cache.pop(next(iter(self.cache.keys())))
        # 新增键值对
        self.cache[key] = value