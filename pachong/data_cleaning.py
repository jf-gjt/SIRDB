import os
import json
import pandas as pd

# 指定文件夹路径
folder_path = r"/Users/zhanganjun/Desktop/tianzhang/data-demo"
output_folder = r"/Users/zhanganjun/Desktop/tianzhang/output"

# 创建一个空的DataFrame来存储提取的数据7
dynamic_data = pd.DataFrame()
diary_data = pd.DataFrame()
project_data = pd.DataFrame()
doctor_data = pd.DataFrame()

# 确定中断点
checkpoint_file = os.path.join(output_folder, "checkpoint.txt")
start_from_checkpoint = False
if os.path.exists(checkpoint_file):
    with open(checkpoint_file, "r") as f:
        last_processed_file = f.read()
        start_from_checkpoint = True

# 递归函数，用于提取嵌套JSON数据的字段
def extract_fields(data, prefix=""):
    fields = {}
    if isinstance(data, dict):
        for key, value in data.items():
            new_prefix = prefix + key + "_" if prefix else key + "_"
            if isinstance(value, (dict, list)):
                fields.update(extract_fields(value, prefix=new_prefix))
            else:
                fields[new_prefix[:-1]] = value
    elif isinstance(data, list):
        for index, item in enumerate(data):
            new_prefix = prefix + str(index) + "_"
            if isinstance(item, (dict, list)):
                fields.update(extract_fields(item, prefix=new_prefix))
            else:
                fields[new_prefix[:-1]] = item
    return fields

# 遍历文件夹中的每个子文件夹
for sample_folder in os.listdir(folder_path):
    sample_path = os.path.join(folder_path, sample_folder)
    if os.path.isdir(sample_path):
        # 处理动态文件夹
        dynamic_folder_path = os.path.join(sample_path, "动态")
        if os.path.exists(dynamic_folder_path) and os.path.isdir(dynamic_folder_path):
            for file in os.listdir(dynamic_folder_path):
                file_path = os.path.join(dynamic_folder_path, file)
                if os.path.isfile(file_path) and file.endswith(".json"):
                    if start_from_checkpoint and file_path <= last_processed_file:
                        continue
                    with open(file_path, "r", encoding="utf-8") as f:
                        json_data = json.load(f)
                        # 提取字段并添加到DataFrame中
                        fields = extract_fields(json_data)
                        fields["Sample"] = sample_folder
                        data_row = pd.DataFrame([fields])
                        dynamic_data = pd.concat([dynamic_data, data_row], ignore_index=True)
                    # 保存为Excel文件
                    dynamic_data = pd.concat([dynamic_data.pop("Sample"), dynamic_data], axis=1)
                    dynamic_data.to_excel(os.path.join(output_folder, "动态_data.xlsx"), index=False)
                    # 更新中断点
                    with open(checkpoint_file, "w") as f:
                        f.write(file_path)

        # 处理日记文件夹
        diary_folder_path = os.path.join(sample_path, "日记")
        if os.path.exists(diary_folder_path) and os.path.isdir(diary_folder_path):
            for file in os.listdir(diary_folder_path):
                file_path = os.path.join(diary_folder_path, file)
                if os.path.isfile(file_path) and file.endswith(".json"):
                    if start_from_checkpoint and file_path <= last_processed_file:
                        continue
                    with open(file_path, "r", encoding="utf-8") as f:
                        json_data = json.load(f)
                        # 提取字段并添加到DataFrame中
                        fields = extract_fields(json_data)
                        fields["Sample"] = sample_folder
                        data_row = pd.DataFrame([fields])
                        diary_data = pd.concat([diary_data, data_row], ignore_index=True)
                    # 保存为Excel文件
                    diary_data = pd.concat([diary_data.pop("Sample"), diary_data], axis=1)
                    diary_data.to_excel(os.path.join(output_folder, "日记_data.xlsx"), index=False)
                    # 更新中断点
                    with open(checkpoint_file, "w") as f:
                        f.write(file_path)

        # 处理项目文件夹
        project_folder_path = os.path.join(sample_path, "项目")
        if os.path.exists(project_folder_path) and os.path.isdir(project_folder_path):
            for project_folder in os.listdir(project_folder_path):
                project_folder_path = os.path.join(project_folder_path, project_folder)
                if os.path.isdir(project_folder_path):
                    for file in os.listdir(project_folder_path):
                        file_path= os.path.join(project_folder_path, file)
                        if os.path.isfile(file_path) and file.endswith(".json"):
                            if start_from_checkpoint and file_path <= last_processed_file:
                                continue
                            with open(file_path, "r", encoding="utf-8") as f:
                                json_data = json.load(f)
                                # 提取字段并添加到DataFrame中
                                fields = extract_fields(json_data)
                                fields["Sample"] = sample_folder
                                fields["Project"] = project_folder
                                data_row = pd.DataFrame([fields])
                                project_data = pd.concat([project_data, data_row], ignore_index=True)
                            # 保存为Excel文件
                            project_data = pd.concat([project_data.pop("Sample"),
                                                      project_data.pop("Project"), project_data], axis=1)
                            project_data.to_excel(os.path.join(output_folder, "项目_data.xlsx"), index=False)
                            # 更新中断点
                            with open(checkpoint_file, "w") as f:
                                f.write(file_path)

        # 处理医生信息文件
        doctor_info_file = os.path.join(sample_path, "医生信息.json")
        if os.path.isfile(doctor_info_file):
            if start_from_checkpoint and doctor_info_file <= last_processed_file:
                continue
            with open(doctor_info_file, "r", encoding="utf-8") as f:
                json_data = json.load(f)
                # 提取字段并添加到DataFrame中
                fields = extract_fields(json_data)
                fields["Sample"] = sample_folder
                data_row = pd.DataFrame([fields])
                doctor_data = pd.concat([doctor_data, data_row], ignore_index=True)
            # 保存为Excel文件
            doctor_data = pd.concat([doctor_data.pop("Sample"), doctor_data], axis=1)
            doctor_data.to_excel(os.path.join(output_folder, "医生信息_data.xlsx"), index=False)
            # 更新中断点
            with open(checkpoint_file, "w") as f:
                f.write(doctor_info_file)

# 删除中断点文件
if os.path.exists(checkpoint_file):
    os.remove(checkpoint_file)

print("处理完毕")