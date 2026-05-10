clear, clc
%生成359个S向量
rng(40); 
n = 898;  
m = 5;
vectors = rand(m, n);  

%生成矩阵I
I = zeros(n, n);
for i = 1:n
    for j = 1:n
        for p = 1:m
            sum = 0;
            d = abs(vectors(p, i) - vectors(p, j));
            c = Imp(d);
            sum = sum + c * exp(-c * d);
        end
        sum = sum/20;
        I(i, j) = sum;
    end
end
I = I - diag(diag(I)) + eye(n);
                

%导入U矩阵
U = csvread('matrix_1.csv');

%计算PR矩阵
PR = I.*U;

%聚类算法
theta = 0.03;
epsilon = 10;
CL = zeros(n, n);
Count = zeros(n, 1);

for i = 1:n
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
    CL(i, 1: filter) = col;
end

writematrix(CL, 'CL.csv');
writematrix(vectors, 'idea.csv');

% PR(PR == -1) = 0;

% % 3. 使用k均值聚类进行聚类
% numClusters = 3;  % 设置要聚类的簇的数量
% [idx, C] = kmeans(PR, numClusters);  % 执行k均值聚类
% 
% class_nodes = cell(numClusters, 1);
% 
% for i = 1:numClusters
%     cluster_nodes = find(idx == i);
%     class_nodes{i} = cluster_nodes;
% end



    



