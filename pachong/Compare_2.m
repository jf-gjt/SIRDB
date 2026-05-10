clc,clear
No = readmatrix('CL.csv');
Com = readmatrix('updated_connection_data.csv');
idea = readmatrix('idea.csv');
A_2 = readmatrix('CL_2_leaders_current.csv');
No_1 = No(2, :);
No_1(find(No_1==0))=[];
No_1 = sort(No_1);
[~, m] = size(No_1);
Com_1 = zeros(m, 5);
for i = 1: m
    Com_1(i, :) = Com(No_1(1, i), :);
end
u = 1;
z = [];
x = [];
while u <= 4
    [k, index] = max(Com_1(:, 5));
    Com_1(index, 5) = -1;
    z(u) = k;
    x(u) = No_1(1, index);
    u = u+1;
end
best_leader = idea(:, x);
a_1 = A_2(:, 1);
for i = 1:4
    dotProduct(i) = sum(best_leader(:, i) .*a_1);
    normA(i) = norm(best_leader(:, i));
    normB = norm(a_1);
    cosineSimilarity(i) = dotProduct(i) / (normA(i) * normB);
end