import pandas as pd
import numpy as np

def algebraic_sum(values):
    return sum(values)

def merge_duplicates(filename):
    # 读取CSV文件
    df = pd.read_csv(filename, encoding='ISO-8859-1')

    #每行下移一个单位
    df_shifted = df.shift(1)

    # 将第一行设为空
    df_shifted.iloc[0] = ''

    # 合并重复元素
    df_merged = df.groupby(df.columns[0], as_index=False)
    df_merged = df_merged.agg({df.columns[4]: np.sum, df.columns[5]: np.sum, df.columns[6]: np.sum})

    # 把id用数字编号
    df_merged.reset_index(drop=True, inplace=True)
    df_merged.index += 1

    # 保存更改后的数据到CSV文件
    df_merged.to_csv('test.csv', index=False, encoding='ISO-8859-1')

    return df_merged

def weight_result(connection_data_filename):
    #读取connection文件
    df_1 = pd.read_csv(connection_data_filename, encoding='ISO-8859-1')

    #对connection_csv的第二列(转发次数)、第三列(评论次数)、第四列(点赞次数)分别赋权重为0.2,0.5,0.3.
    #按权加和写入第三列
    sums = 0.2*df_1.iloc[:, 1] + 0.5*df_1.iloc[:, 2] + 0.3*df_1.iloc[:, 3]

    # 创建新列
    df_1[4] = sums

    #更新标题行
    df_1.rename(columns={df_1.columns[4]: 'Weighed'}, inplace=True)

    # 保存到新的CSV文件
    df_1.to_csv("updated_" + connection_data_filename, index=False, encoding="utf-8")
    print("添加加权结果的CSV保存在updated_{}".format(connection_data_filename))

def main():
    filename = "cleaning_results.csv"  # 替换为你的CSV文件名

    # 合并重复元素
    df_merged = merge_duplicates(filename)

    # 创建新的CSV文件
    df_merged.to_csv("connection_data.csv", index=False, encoding="ISO-8859-1")
    print("已将重复元素合并并保存到connection_data.csv文件。")
    connection_data_filename = "connection_data.csv"

    #计算加权结果
    weight_result(connection_data_filename)


if __name__ == "__main__":
    main()
