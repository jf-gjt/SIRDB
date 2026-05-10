clc,clear
% 读取CSV文件
data = readtable('cleaning_results.csv');

% 将时间数据转换为datetime格式
timeData = datetime(data.Time, 'InputFormat', 'yyyy/MM/dd HH:mm');

% 初始化变量
splitIndices = []; % 存储分割点所在的行序号

% 计算时间间隔（以分钟为单位）
timeIntervals = minutes(diff(timeData));

% 找到分割点所在的行序号
for i = 1:length(timeIntervals)
    if timeIntervals(i) >= 30
        splitIndices = [splitIndices; i+1];
    end
end

%总人数变化图
figure(1)
[z, ~] = size(splitIndices);
x = 1:z;
plot(x, splitIndices', 'LineWidth', 2.0);
xlabel('Time interval');
ylabel('The total number of opinion leaders');

%I1变化图
data_1 = csvread('matrix.csv');
[z, ~] = size(data_1);
dis = 50;
CL_cell  = cell(fix(z/dis)+1, 1);
for i = 1:fix(z/dis):z
    A = data_1(1:i, 1:i);
    
    rng(0); 
    n = i;  
    m = 5;
    vectors = rand(m, n);  

    %生成矩阵I
    I = zeros(n, n);
    for k = 1:n
        for j = 1:n
            for p = 1:m
                sum = 0;
                d = abs(vectors(p, k) - vectors(p, j));
                c = Imp(d);
                sum = sum + c * exp(-c * d);
            end
            sum = sum/20;
            I(k, j) = sum;
        end
    end
    I = I - diag(diag(I)) + eye(n);
    
    PR = I.*A;
    
    theta = 0.03;
    epsilon = 10;
    CL = zeros(n, n);
    Count = zeros(n, 1);
    for k = 1:n
        for p = 1:n
            for j = 1:n
                if PR(p, j) > theta
                    Count(p, 1) = Count(p, 1) +1;
                end
            end
        end
        [~, no] = max(Count);
        col = [];
        col = [col, no];
        filter = 1;
        for j = 1:n
            if PR(no, j) > theta && j ~= no
                col = [col, j];
                PR(:, j) = -100;
                PR(j, :) = -100;
                filter = filter + 1;
            end
        end
        PR(:, no) = -100;
        PR(no, :) = -100;
        if filter < epsilon
            break
        end
        CL(k, 1: filter) = col;
    end
    CL_cell{i} = CL;
end

[a, ~] = size(CL_cell);
cal_1 = {};
cal_2 = {};
for i = 2: a
    if isempty(CL_cell{i}) == 0
        cal_1{end+1} = nnz(CL_cell{i}(1, :));
        cal_2{end+1} = nnz(CL_cell{i}(2, :));
    end
end
[~, t] =size(cal_1);
cal_1 = cell2mat(cal_1);
cal_2 = cell2mat(cal_2);

figure(2)
[~, b] = size(cal_1);
x = 2:1:b;
plot(x, cal_1(1, 2:b)./cal_2(1, 2:b),'LineWidth', 2.0);
xlabel('Time interval');
ylabel('The ratio of leaders participating in CL_1 to CL_2');
hold on;
scatter(x,cal_1(1, 2:b)./cal_2(1, 2:b),'*');



    
    
    

