clc, clear;
k = 0.4;
b = 0.03;
d = 0.02;
lam1 = 0.1;
lam2 = 0.3;
al12 = 0.05;
al21 = 0.08;
ga1 = 0.03;
ga2 = 0.07;

syms S I1 I2 R1 R2 

%Define a matrix of variables
x = [S I1 I2 R1 R2];

% Define the ODEs of the system
eqns = [k*b-lam1*S*I1-lam2*S*I2-d*S;
            lam1*S*I1-(d+ga1+al12)*I1+al21*I2;
            lam2*S*I2-(d+ga2+al21)*I2+al12*I1;
            ga1*I1-d*R1;
            ga2*I2-d*R2];

%Solve stable points of the system
sol = solve(eqns == [0; 0; 0; 0; 0],[S,I1,I2,R1,R2]);
S_star = roundn(double(sol.S), -2);
I1_star = roundn(double(sol.I1), -2);
I2_star = roundn(double(sol.I2), -2);
R1_star = roundn(double(sol.R1), -2);
R2_star = roundn(double(sol.R2), -2);

%Create the matrix of stable points
A = [S_star, I1_star, I2_star, R1_star, R2_star];
[m,n] = size(A);
B = A;

%Mark the unreasonable stable points
for i = 1:m
    for j = 1:n
        if B(i,j) < 0
            B(i,1) = -1;
            break
        end
    end
end

f = @(t,x)[k*b-lam1*S*I1-lam2*S*I2-d*S;
               lam1*S*I1-(d+ga1+al12)*I1+al21*I2;
               lam2*S*I2-(d+ga2+al21)*I2+al12*I1;
               ga1*I1-d*R1;
               ga2*I2-d*R2];

% Create Lyapunov function
P = eye(5); 
V = @(x) x' * P * x;

% Calculate the Derivatives of Lyapunov function
dV = jacobian(V([S; I1; I2; R1; R2]), [S, I1, I2, R1, R2]) * f(0, [S; I1; I2; R1; R2]);
F = dV;

%Judge the stability at the certain stable points
for i = 1:m
    if B(i,1) ~= -1
        value_dV = double(subs(dV, [S I1 I2 R1 R2], [B(i,1) B(i,2) B(i,3) B(i,4) B(i,5)]));
        if value_dV <= 0
            result = 'The system is stable';
        else
            result = 'The system is not stable';
        end
        sprintf('%s at(%.2f,%.2f,%.2f,%.2f,%.2f)', result, B(i,1), B(i,2), B(i,3), B(i,4), B(i,5))
    end
end


