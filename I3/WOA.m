clc,clear
CL = readmatrix('CL.csv');
CL_1 = [];
CL_2 = [];
CL_3 = [];
CL_4 = [];
rng(0); 

for j = 1:length(CL(1,:))
    if CL(1,j) ~= 0
        CL_1 = [CL_1, CL(1, j)];
    end
end
for j = 1:length(CL(2,:))
    if CL(2,j) ~= 0
        CL_2 = [CL_2, CL(2, j)];
    end
end
for j = 1:length(CL(3,:))
    if CL(3,j) ~= 0
        CL_3 = [CL_3, CL(3, j)];
    end
end
for j = 1:length(CL(4,:))
    if CL(4,j) ~= 0
        CL_4 = [CL_4, CL(4, j)];
    end
end

num = 5;

data = csvread('matrix.csv');
idea = csvread('idea.csv');

CL_1 = sort(CL_1);
[~, z_1] = size(CL_1);
cl_1 = zeros(z_1, z_1);
for i = 1: z_1
    for j = 1: z_1
        cl_1(i, j) = data(CL_1(i), CL_1(j));
    end
end

CL_2 = sort(CL_2);
[~, z_2] = size(CL_2);
cl_2 = zeros(z_2, z_2);
for i = 1: z_2
    for j = 1: z_2
        cl_2(i, j) = data(CL_2(i), CL_2(j));
    end
end

CL_3 = sort(CL_3);
[~, z_3] = size(CL_3);
cl_3 = zeros(z_3, z_3);
for i = 1: z_3
    for j = 1: z_3
        cl_3(i, j) = data(CL_3(1), CL_3(j));
    end
end
 
CL_4 = sort(CL_4);
[~, z_4] = size(CL_4);
cl_4 = zeros(z_4, z_4);
for i = 1: z_4
    for j = 1: z_4
        cl_4(i, j) = data(CL_4(1), CL_4(j));
    end
end
 
idea_1 = zeros(num, z_1);
idea_2 = zeros(num, z_2);
idea_3 = zeros(num, z_3);
idea_4 = zeros(num, z_4);
for i = 1:z_1
    idea_1(:, i) = idea(:, CL_1(i));
end
  for i = 1:z_2
    idea_2(:, i) = idea(:, CL_2(i));
  end
for i = 1:z_3
    idea_3(:, i) = idea(:, CL_3(i));
end
for i = 1:z_4
    idea_4(:, i) = idea(:, CL_4(i));
end

Best_1 = zeros(num, 20);
% 参数设置
numWhales = 30;         % 鲸鱼的数量
maxIterations = 100;   % 最大迭代次数

% 初始化鲸鱼5个纬度的意见
dim = num;  
whales = rand(dim, numWhales);

%初始化鲸鱼适应度
fitness = zeros(numWhales, 1);       % 适应度

% 初始化鲸鱼在网络中的位置位置
 new_data = rand(z_1+numWhales, z_1+numWhales);
 new_data(1:z_1, 1:z_1) = zeros(z_1, z_1);
 plus = zeros(z_1+numWhales, z_1+numWhales);
 plus(1:z_1, 1:z_1) = cl_1;
 data_1 = plus + new_data;
 for i = z_1 + 1: z_1 + numWhales
     data_1(i, i) = 1;
 end
 for i = 1:z_1 + numWhales
     for j = 1:z_1 + numWhales
         if data_1(i, j) ~= 0
             data_1(i, j) = 1;
         end
     end
 end
 
 %计算鲸鱼和其他agent的Reputation
 bc = BC(data_1);
 cc = CC(data_1);
 dc = DC(data_1);
 O_1 = bc .* cc ./dc;

% 主循环
sum_x = zeros(num, 1);
for i = 1: num
    for j = 1: z_1
        sum_x(i, 1) = sum_x(i, 1) + idea_1(i, j);
    end
end
average_x = sum_x /z_1;
for iter = 1:maxIterations
    a = 2 - iter * (2 / maxIterations);  % 更新参数a
    
    for i = 1:numWhales
        % 计算适应度
        fitness(i) = O(whales(:, i), average_x, cc(i), bc(i), dc(i), num);
    end
    
    [~, sortedIndices] = sort(fitness, 'descend');  % 按适应度降序
    
    % 更新意见领袖的位置
    bestWhale = whales(:, sortedIndices(1));
    
    % 更新鲸鱼的位置
    for i = 1:numWhales
        r1 = rand();  % 随机数1
        r2 = rand();  % 随机数2
        
        A = 2 * a * r1 - a;  % 更新参数A
        C = 2 * r2;          % 更新参数C
        
        p = rand();
        if p < 0.5
            if abs(A) >= 1
                  D = abs(C * bestWhale - whales(:, i));  % 计算距离差
                  % 更新鲸鱼位置
                  whales(:, i) = bestWhale - A .* D;
            else
                  X_rand = rand(num, 1);
                  D = abs(C * X_rand - whales(:, i));
                  % 更新鲸鱼位置
                  whales(:, i) = X_rand - A .* D;
            end
        else
              D = abs(bestWhale - whales(:, i));  % 计算距离差
              b = 0.5;
              I = -1 + 2 * rand();
              % 更新鲸鱼位置
              whales(:, i) = D * exp(b * I) * cos(2*pi*I) + bestWhale;
        end
    end
    if iter >= 81
        BestFitness_1 = max(fitness);
        Best_1(:, iter-80) = whales(:, fitness == BestFitness_1);   
    end
end

[l,w] = size(Best_1);
for i = 1:1
    for j = 1:w
        if Best_1(i, j) < 0
            Best_1(i, j) = 0;
        elseif Best_1(i, j) > 1
            Best_1(i, j) = 1;
        end
    end
end

writematrix(Best_1, 'CL_1_leaders_I3.csv');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Best_2 = zeros(num, 5);
% 参数设置
numWhales = 30;         % 鲸鱼的数量
maxIterations = 100;   % 最大迭代次数

% 初始化鲸鱼20个纬度的意见
dim = num;  
whales = rand(dim, numWhales);

%初始化鲸鱼适应度
fitness = zeros(numWhales, 1);       % 适应度

% 初始化鲸鱼在网络中的位置位置
 new_data = rand(z_2+numWhales, z_2+numWhales);
 new_data(1:z_2, 1:z_2) = zeros(z_2, z_2);
 plus = zeros(z_2+numWhales, z_2+numWhales);
 plus(1:z_2, 1:z_2) = cl_2;
 data_2 = plus + new_data;
 for i = z_2 + 1: z_2 + numWhales
     data_2(i, i) = 1;
 end
 for i = 1:z_2 + numWhales
     for j = 1:z_2 + numWhales
         if data_2(i, j) ~= 0
             data_2(i, j) = 1;
         end
     end
 end
 
 %计算鲸鱼和其他agent的Reputation
 bc = BC(data_2);
 cc = CC(data_2);
 dc = DC(data_2);
 O_2 = bc .* cc ./dc;

% 主循环
sum_x = zeros(num, 1);
for i = 1: num
    for j = 1: z_2
        sum_x(i, 1) = sum_x(i, 1) + idea_2(i, j);
    end
end
average_x = sum_x /z_2;
for iter = 1:maxIterations
    a = 2 - iter * (2 / maxIterations);  % 更新参数a
    
    for i = 1:numWhales
        % 计算适应度
        fitness(i) = O(whales(:, i), average_x, cc(i), bc(i), dc(i),num);
    end
    
    [~, sortedIndices] = sort(fitness, 'descend');  % 按适应度降序
    
    % 更新意见领袖的位置
    bestWhale = whales(:, sortedIndices(1));
    
    % 更新鲸鱼的位置
    for i = 1:numWhales
        r1 = rand();  % 随机数1
        r2 = rand();  % 随机数2
        
        A = 2 * a * r1 - a;  % 更新参数A
        C = 2 * r2;          % 更新参数C
        
        p = rand();
        if p < 0.5
            if abs(A) >= 1
                  D = abs(C * bestWhale - whales(:, i));  % 计算距离差
                  % 更新鲸鱼位置
                  whales(:, i) = bestWhale - A .* D;
            else
                  X_rand = rand(num, 1);
                  D = abs(C * X_rand - whales(:, i));
                  % 更新鲸鱼位置
                  whales(:, i) = X_rand - A .* D;
            end
        else
              D = abs(bestWhale - whales(:, i));  % 计算距离差
              b = 0.5;
              I = -1 + 2 * rand();
              % 更新鲸鱼位置
              whales(:, i) = D * exp(b * I) * cos(2*pi*I) + bestWhale;
        end
    end
    if iter >= 81
        BestFitness_2 = max(fitness);
        Best_2(:, iter-80) = whales(:, fitness == BestFitness_2);  
    end
end

[l,w] = size(Best_2);
for i = 1:l
    for j = 1:w
        if Best_2(i, j) < 0
            Best_2(i, j) = 0;
        elseif Best_2(i, j) > 1
            Best_2(i, j) = 1;
        end
    end
end

writematrix(Best_2, 'CL_2_leaders_I3.csv');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Best_3 = zeros(num, 5);
% 参数设置
numWhales = 5;         % 鲸鱼的数量
maxIterations = 100;   % 最大迭代次数

% 初始化鲸鱼20个纬度的意见
dim = num;  
whales = rand(dim, numWhales);

%初始化鲸鱼适应度
fitness = zeros(numWhales, 1);       % 适应度

% 初始化鲸鱼在网络中的位置位置
 new_data = rand(z_3+numWhales, z_3+numWhales);
 new_data(1:z_3, 1:z_3) = zeros(z_3, z_3);
 plus = zeros(z_3+numWhales, z_3+numWhales);
 plus(1:z_3, 1:z_3) = cl_3;
 data_3 = plus + new_data;
 for i = z_3 + 1: z_3 + numWhales
     data_3(i, i) = 1;
 end
 for i = 1:z_3 + numWhales
     for j = 1:z_3 + numWhales
         if data_3(i, j) ~= 0
             data_3(i, j) = 1;
         end
     end
 end
 
 %计算鲸鱼和其他agent的Reputation
 bc = BC(data_3);
 cc = CC(data_3);
 dc = DC(data_3);
 O_1 = bc .* cc ./dc;

% 主循环
sum_x = zeros(num, 1);
for i = 1: num
    for j = 1: z_3
        sum_x(i, 1) = sum_x(i, 1) + idea_3(i, j);
    end
end
average_x = sum_x /z_3;
for iter = 1:maxIterations
    a = 2 - iter * (2 / maxIterations);  % 更新参数a
    
    for i = 1:numWhales
        % 计算适应度
        fitness(i) = O(whales(:, i), average_x, cc(i), bc(i), dc(i),num);
    end
    
    [~, sortedIndices] = sort(fitness, 'descend');  % 按适应度降序
    
    % 更新意见领袖的位置
    bestWhale = whales(:, sortedIndices(1));
    
    % 更新鲸鱼的位置
    for i = 1:numWhales
        r1 = rand();  % 随机数1
        r2 = rand();  % 随机数2
        
        A = 2 * a * r1 - a;  % 更新参数A
        C = 2 * r2;          % 更新参数C
        
        p = rand();
        if p < 0.5
            if abs(A) >= 1
                  D = abs(C * bestWhale - whales(:, i));  % 计算距离差
                  % 更新鲸鱼位置
                  whales(:, i) = bestWhale - A .* D;
            else
                  X_rand = rand(num, 1);
                  D = abs(C * X_rand - whales(:, i));
                  % 更新鲸鱼位置
                  whales(:, i) = X_rand - A .* D;
            end
        else
              D = abs(bestWhale - whales(:, i));  % 计算距离差
              b = 0.5;
              I = -1 + 2 * rand();
              % 更新鲸鱼位置
              whales(:, i) = D * exp(b * I) * cos(2*pi*I) + bestWhale;
        end
    end
    if iter >= 96
        BestFitness_3 = max(fitness);
        Best_3(:, iter-95) = whales(:, fitness == BestFitness_3);   
    end
end

[l, w] = size(Best_3);
for i = 1:l
    for j = 1:w
        if Best_3(i, j) < 0
            Best_3(i, j) = 0;
        elseif Best_3(i, j) > 1
            Best_3(i, j) = 1;
        end
    end
end
        
writematrix(Best_3, 'CL_3_leaders_I3.csv');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Best_4 = zeros(num, 5);
% 参数设置
numWhales = 5;         % 鲸鱼的数量
maxIterations = 100;   % 最大迭代次数

% 初始化鲸鱼20个纬度的意见
dim = num;  
whales = rand(dim, numWhales);

%初始化鲸鱼适应度
fitness = zeros(numWhales, 1);       % 适应度

% 初始化鲸鱼在网络中的位置位置
 new_data = rand(z_4+numWhales, z_4+numWhales);
 new_data(1:z_4, 1:z_4) = zeros(z_4, z_4);
 plus = zeros(z_4+numWhales, z_4+numWhales);
 plus(1:z_4, 1:z_4) = cl_4;
 data_4 = plus + new_data;
 for i = z_4 + 1: z_4 + numWhales
     data_4(i, i) = 1;
 end
 for i = 1:z_4 + numWhales
     for j = 1:z_4 + numWhales
         if data_4(i, j) ~= 0
             data_4(i, j) = 1;
         end
     end
 end
 
 %计算鲸鱼和其他agent的Reputation
 bc = BC(data_4);
 cc = CC(data_4);
 dc = DC(data_4);
 O_1 = bc .* cc ./dc;

% 主循环
sum_x = zeros(num, 1);
for i = 1: num
    for j = 1: z_4
        sum_x(i, 1) = sum_x(i, 1) + idea_4(i, j);
    end
end
average_x = sum_x /z_4;
for iter = 1:maxIterations
    a = 2 - iter * (2 / maxIterations);  % 更新参数a
    
    for i = 1:numWhales
        % 计算适应度
        fitness(i) = O(whales(:, i), average_x, cc(i), bc(i), dc(i),num);
    end
    
    [~, sortedIndices] = sort(fitness, 'descend');  % 按适应度降序
    
    % 更新意见领袖的位置
    bestWhale = whales(:, sortedIndices(1));
    
    % 更新鲸鱼的位置
    for i = 1:numWhales
        r1 = rand();  % 随机数1
        r2 = rand();  % 随机数2
        
        A = 2 * a * r1 - a;  % 更新参数A
        C = 2 * r2;          % 更新参数C
        
        p = rand();
        if p < 0.5
            if abs(A) >= 1
                  D = abs(C * bestWhale - whales(:, i));  % 计算距离差
                  % 更新鲸鱼位置
                  whales(:, i) = bestWhale - A .* D;
            else
                  X_rand = rand(num, 1);
                  D = abs(C * X_rand - whales(:, i));
                  % 更新鲸鱼位置
                  whales(:, i) = X_rand - A .* D;
            end
        else
              D = abs(bestWhale - whales(:, i));  % 计算距离差
              b = 0.5;
              I = -1 + 2 * rand();
              % 更新鲸鱼位置
              whales(:, i) = D * exp(b * I) * cos(2*pi*I) + bestWhale;
        end
    end
    if iter >= 96
        BestFitness_4 = max(fitness);
        Best_4(:, iter-95) = whales(:, fitness == BestFitness_4);   
    end
end

[l, w] = size(Best_4);
for i = 1:l
    for j = 1:w
        if Best_4(i, j) < 0
            Best_4(i, j) = 0;
        elseif Best_4(i, j) > 1
            Best_4(i, j) = 1;
        end
    end
end
        
writematrix(Best_4, 'CL_4_leaders_I3.csv');






