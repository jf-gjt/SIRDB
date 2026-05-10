clc, clear;
N0 = 1000;
S0 = 0;
I10 = 10;
I20 = 10;
R10 = 0;
R20 = 0;
B0 = 980;
D0 = 0;
tspan = [0 500];
k = 0.4;
b = 0.03;
d = 0.02;
lam1 = 0.1;
lam2 = 0.3;
al12 = 0.05;
al21 = 0.08;
ga1 = 0.03;
ga2 = 0.07;

delta_1 = 5;
I10_1 = I10 + delta_1;
I20_1 = I20 - delta_1;

delta_2 = 7;
I10_2 = I10 + delta_2;
I20_2 = I20 - delta_2;

z0 = [N0 B0 D0 S0 I10 I20 R10 R20];
options = odeset('MaxStep', 1e-2);
[t,z] = ode45(@(t,z) funSIRDB(t,z,N0,k,b,d,lam1,lam2,al12,al21,ga1,ga2),tspan,z0,options);
N = z(:,1);
B = z(:,2);
D = z(:,3);
S = z(:,4);
I1 = z(:,5);
I2 = z(:,6);
R1 = z(:,7);
R2 = z(:,8);

z0_1 = [N0 B0 D0 S0 I10_1 I20_1 R10 R20];
options = odeset('MaxStep', 1e-2);
[t,z_1] = ode45(@(t,z_1) funSIRDB(t,z_1,N0,k,b,d,lam1,lam2,al12,al21,ga1,ga2),tspan,z0_1,options);
N_1 = z_1(:,1);
B_1 = z_1(:,2);
D_1 = z_1(:,3);
S_1 = z_1(:,4);
I1_1 = z_1(:,5);
I2_1 = z_1(:,6);
R1_1 = z_1(:,7);
R2_1 = z_1(:,8);

z0_2 = [N0 B0 D0 S0 I10_2 I20_2 R10 R20];
options = odeset('MaxStep', 1e-2);
[t,z_2] = ode45(@(t,z_2) funSIRDB(t,z_2,N0,k,b,d,lam1,lam2,al12,al21,ga1,ga2),tspan,z0_2,options);
N_2 = z_2(:,1);
B_2 = z_2(:,2);
D_2 = z_2(:,3);
S_2 = z_2(:,4);
I1_2 = z_2(:,5);
I2_2 = z_2(:,6);
R1_2 = z_2(:,7);
R2_2 = z_2(:,8);

figure(1);
plot3(S,I1,I2,'-g','linewidth',1.0);
grid on;
hold on;
plot3(S_1,I1_1,I2_1,'-r','linewidth',1.0);
plot3(S_2,I1_2,I2_2,'-c','linewidth',1.0);
xlabel('S_1');
ylabel('I_1');
zlabel('I_2');
legend('\delta = 0','\delta = 5', '\delta = 7');

figure(2);
plot3(t,abs(I1-I1_1),abs(I1-I1_2),'-g','linewidth',1.0);
xlabel('t');
ylabel('The absolute value of the changes in I_1');
zlabel('The absolute value of the changes in I_2');
hold on;
grid on;
plot3(t,abs(I2-I2_1),abs(I2-I2_2),'-r','linewidth',1.0);
legend('\delta = 5', '\delta = 7');

