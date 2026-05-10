import pandas as pd
import numpy as np


#读取文件
filename = 'updated_connection_data.csv'
df = pd.read_csv(filename)

# 取出某一列放入列表
edge_data = df['Weighed'].tolist()

# 构造关系矩阵
length = len(edge_data)
num_nodes = length
matrix = np.random.rand(num_nodes, num_nodes)
for i in range(length):
    for j in range(length):
        sum = edge_data[i] + edge_data[j]
        if (sum != 0):
            matrix[i, j] = edge_data[i] / sum
        else:
            matrix[i, j] = 0

        if (i == j):
            matrix[i, j] = 1
# 创建DataFrame对象
df = pd.DataFrame(matrix)

# 保存矩阵信息到CSV文件
df.to_csv('matrix.csv', header=None, index=False)





