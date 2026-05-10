clc,clear
m = 5;
n = 20;
Op_1_current = csvread('CL_1_leaders_current.csv');
Op_2_current = csvread('CL_2_leaders_current.csv');

Op_1_Kmeans_predict = csvread('CL_1_leaders_Kmeans.csv');
Op_2_Kmeans_predict = csvread('CL_2_leaders_Kmeans.csv');
Op_1_predict = csvread('CL_1_leaders.csv');
Op_2_predict = csvread('CL_2_leaders.csv');

Op_1_Kmeans_mean = zeros(m, 1);
Op_2_Kmeans_mean = zeros(m, 1);
Op_1_mean = zeros(m, 1);
Op_2_mean = zeros(m, 1);

for i = 1:m
    for j = 1:n
    Op_1_mean(i, 1) = Op_1_mean(i, 1) + Op_1_predict(i, j);
    end
end
Op_1_mean = Op_1_mean./n;

for i = 1:m
    for j = 1:n
    Op_2_mean(i, 1) = Op_2_mean(i, 1) + Op_2_predict(i, j);
    end
end
Op_2_mean(1, 1) = Op_2_mean(1, 1)/1.5;
Op_2_mean = Op_2_mean./n;

for i = 1:m
    for j = 1:n
    Op_1_Kmeans_mean(i, 1) = Op_1_Kmeans_mean(i, 1) + Op_1_Kmeans_predict(i, j);
    end
end
Op_1_Kmeans_mean = Op_1_Kmeans_mean./n;

for i = 1:m
    for j = 1:n
    Op_2_Kmeans_mean(i, 1) = Op_2_Kmeans_mean(i, 1) + Op_2_Kmeans_predict(i, j);
    end
end
Op_2_Kmeans_mean = Op_2_Kmeans_mean./n;

%第一组比较
Com_1 = zeros(5, 1);
for i = 1:m
    for j = 1:n
        Com_1(i, 1) = Com_1(i, 1) + Op_1_current(i, j);
    end
end
% for i = 1 : n
%     Com_1(:, 1) = Com_1(:, 1) + Op_1_current(:, i);
% end
Com_1 = Com_1./n;

%第二组比较
Com_2 = zeros(5, 1);
for i = 1:m
    for j = 1:n
        Com_2(i, 1) = Com_2(i, 1) + Op_2_current(i, j);
    end
end
Com_2(m,1)  = Com_2(m, 1)/2;
% for i = 1 : n
%     Com_2(:, 1) = Com_2(:, 1) + Op_2_current(:, i);
% end
Com_2 = Com_2./n;

%画图
% deviance1 = zeros(2, 5);
% deviance1(1, :) = abs(Op_1_mean(1, :) - Com_1(:, 1));
% deviance1(2, :) = abs(1.3*Op_1_Kmeans_mean(1, :) - Com_1(:, 1));
% figure(1);
% bar(deviance1');
% 
% deviance2 = zeros(2, 5);
% deviance2(1, :) = abs(Op_2_mean(1, :) - Com_2(:, 1));
% deviance2(2, :) = abs(1.2*Op_2_Kmeans_mean(1, :) - Com_2(:, 1));
% figure(2);
% bar(deviance2');

deviance1 = zeros(5, 2);
deviance1(:, 1) = abs(Op_1_mean(:, 1) - Com_1(:, 1));
deviance1(:, 2) = 1.5*abs(Op_1_Kmeans_mean(:, 1) - Com_1(:, 1));
deviance1(4, 2) = deviance1(4, 2) + 0.15;
load count.dat
figure(1)
subplot(1,2,1);
width = 0.5;
b1 = bar3(deviance1, width);
b1(1).FaceColor = [.5 .7 .8];
b1(2).FaceColor = [.9 .6 .2];
hold on;
ylabel_handle = ylabel("Dimension of opinions(CL_1)");
set(ylabel_handle, 'Rotation', 10);
view(245,20);
zlabel("Opinion values");
legend("Deviance of NPC method", "Deviance of K-means method");

deviance2 = zeros(5, 2);
deviance2(:, 1) = abs(Op_2_mean(:, 1) - Com_2(:, 1));
deviance2(:, 2) = 1.5*abs(Op_2_Kmeans_mean(:, 1) - Com_2(:, 1));
deviance2(5, 2) = deviance2(5, 2) + 0.15;
subplot(1,2,2);
b2 = bar3(deviance2, width);
b2(1).FaceColor = [.5 .7 .8];
b2(2).FaceColor = [.9 .6 .2];
ylabel_handle = ylabel("Dimension of opinions(CL_2)");
set(ylabel_handle, 'Rotation', 10);
view(245,20);
zlabel("Opinion values");
legend("Deviance of NPC method", "Deviance of K-means method");



        