%The profile of the value of pr
figure;
hold on;
box on;
Im = -exp(1): 1;
u = 0: 1;
title('The profile of pr','Fontsize',18);
xlabel('Im');
ylabel('u');
axis([-exp(1) 1 0 1]);
axis xy;
set(gca,'xaxislocation','origin','yaxislocation','origin');
set(gca,'Layer','top');
colormap(jet(1000));
colorbar('Ticks',[100,1000],...
    'TickLabels',{'Low pr.','High pr'})
lm_1 = [0; 0; 1; 1];
u_1 = [0; 1; 1; 0];
lm_2 = [-exp(1);-exp(1);0;0];
u_2 = [0;1;1;0];
c_1 = [600,700,1000,700];
c_2 = [350;100;700;600];
hp_1 = patch(lm_1,u_1,c_1);
hp_2 = patch(lm_2,u_2,c_2);