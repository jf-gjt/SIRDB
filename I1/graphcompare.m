clc,clear

data = csvread("CL_1_leaders_I10.csv");
r = mean(data,2);
data1 = csvread("CL_1_leaders_I10_current.csv");
r1 = mean(data1,2);
data2 = csvread("CL_2_leaders_I10.csv");
r2 = mean(data2,2);
data3 = csvread("CL_2_leaders_I10_current.csv");
r3 = mean(data3,2);

k = [r-r1, r2-r3];

subplot(2,1,1);
bar(k,'grouped');
hold on;
ylim([-1,1]);
yticks(-1:0.5:1);
legend('Cluster1', 'Cluster2');
xlabel('Dimensions');
ylabel({'The value  of','(predicted value - genuine value)'})

