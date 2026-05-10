clc,clear
No = readmatrix('CL.csv');
Com = readmatrix('updated_connection_data.csv');
idea = readmatrix('idea.csv');
A_1 = readmatrix('CL_1_leaders_current.csv');
A_2 = readmatrix('CL_2_leaders_current.csv');
No_1 = No(1, :);
No_1(find(No_1==0))=[];
No_1 = sort(No_1);
[~, m] = size(No_1);
Com_1 = zeros(m, 5);

f = 10;

No_2 = No(2, :);
No_2(find(No_2==0))=[];
No_2 = sort(No_2);
[~, n] = size(No_2);
Com_2 = zeros(n, 5);
for i = 1: m
    Com_1(i, :) = Com(No_1(1, i), :);
end
u = 1;
z = [];
x = [];
while u <= f
    [k, index] = max(Com_1(:, 5));
    Com_1(index, 5) = -1;
    z(u) = k;
    x(u) = No_1(1, index);
    u = u+1;
end
best_leader = idea(:, x);
a_1 = A_1(:, 1);
for i = 1:f
    dotProduct(i) = sum(best_leader(:, i) .*a_1);
    normA(i) = norm(best_leader(:, i));
    normB = norm(a_1);
    cosineSimilarity_1(i) = dotProduct(i) / (normA(i) * normB);
end

for i = 1: n
    Com_2(i, :) = Com(No_2(1, i), :);
end
u = 1;
z = [];
x = [];
while u <= f
    [k, index] = max(Com_2(:, 5));
    Com_2(index, 5) = -1;
    z(u) = k;
    x(u) = No_2(1, index);
    u = u+1;
end
best_leader = idea(:, x);
a_2 = A_2(:, 1);
for i = 1:f
    dotProduct(i) = sum(best_leader(:, i) .*a_2);
    normA(i) = norm(best_leader(:, i));
    normB = norm(a_2);
    cosineSimilarity_2(i) = dotProduct(i) / (normA(i) * normB);
end

y_1 = cosineSimilarity_1;
y_2 = cosineSimilarity_2;

figure(1);
rank = {'1', '2', '3', '4','5','6'};
bar(1:numel(rank), [y_1(1,[1,2,3,4,5,6]); y_2(1,[1,2,3,4,5,6])]', 0.4, 'grouped');
set(gca, 'ColorOrder', [[255 174 50]/255; [150 150 251]/255]);
hold on;
line([0, length(rank)+1], [mean(y_1(1,[1,2,3,4,5,6])), mean(y_1(1,[1,2,3,4,5,6]))], 'Color', [255 174 50]/255, 'LineStyle', '--', 'LineWidth', 1);
line([0, length(rank)+1], [mean(y_2(1,[1,2,3,4,5,6])), mean(y_2(1,[1,2,3,4,5,6]))], 'Color', [150 150 251]/255, 'LineStyle', '--', 'LineWidth', 1);
legend('CS in CL_1', 'CS in CL_2', 'mean value of CS in CL_1', 'mean value of CS in CL_2');

