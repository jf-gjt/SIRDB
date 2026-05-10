clc,clear
data = csvread('matrix.csv');

subMatrix_1 = data(1:90, 1:90);
subMatrix_2 = data(91:180, 1:90);
subMatrix_3 = data(1:90, 91:180);
subMatrix_4 = data(91:180, 91:180);
subMatrix_5 = data(181:270, 1:90);
subMatrix_6 = data(271:359, 1:90);
subMatrix_7 = data(181:270, 91:180);
subMatrix_8 = data(271:359, 91:180);
subMatrix_9 = data(1:90, 181:270);
subMatrix_10 = data(91:180, 181:270);
subMatrix_11 = data(1:90, 271:359);
subMatrix_12 = data(91:180, 271:359);
subMatrix_13 = data(181:270, 181:270);
subMatrix_14 = data(271:359, 181:270);
subMatrix_15 = data(181:270, 271:359);
subMatrix_16 = data(271:359, 271:359);

figure;

%1
subplot(4,4,1);

imagesc(subMatrix_1)
h_1 = heatmap(subMatrix_1, 'XLabel', 'Node id from 1 to 90', 'YLabel', 'Node id from 1 to 90');
h_1.CellLabelFormat = '%0.3f'; 
h_1.Colormap = parula;
h_1.GridVisible = 'off';

ax_1 = gca;
ax_1.XDisplayLabels = nan(size(ax_1.XDisplayData));
ax_1.YDisplayLabels = nan(size(ax_1.YDisplayData));

%2
subplot(4,4,2);

h_2 = heatmap(subMatrix_2, 'XLabel', 'Node id from 91 to 180', 'YLabel', 'Node id from 1 to 90');
h_2.CellLabelFormat = '%0.3f'; 
h_2.Colormap = parula;
h_2.GridVisible = 'off';

ax_2 = gca;
ax_2.XDisplayLabels = nan(size(ax_2.XDisplayData));
ax_2.YDisplayLabels = nan(size(ax_2.YDisplayData));

%3
subplot(4,4,5);

h_3 = heatmap(subMatrix_3, 'XLabel', 'Node id from 1 to 90', 'YLabel', 'Node id from 91 to 180');
h_3.CellLabelFormat = '%0.3f'; 
h_3.Colormap = parula;
h_3.GridVisible = 'off';

ax_3 = gca;
ax_3.XDisplayLabels = nan(size(ax_3.XDisplayData));
ax_3.YDisplayLabels = nan(size(ax_3.YDisplayData));

%4
subplot(4,4,6);
 
h_4 = heatmap(subMatrix_4, 'XLabel', 'Node id from 91 to 180', 'YLabel', 'Node id from 91 to 180');
h_4.CellLabelFormat = '%0.3f'; 
h_4.Colormap = parula;
h_4.GridVisible = 'off';
 
ax_4 = gca;
ax_4.XDisplayLabels = nan(size(ax_4.XDisplayData));
ax_4.YDisplayLabels = nan(size(ax_4.YDisplayData));

%5
subplot(4,4,3);

h_5 = heatmap(subMatrix_5, 'XLabel', 'Node id from 181 to 270', 'YLabel', 'Node id from 1 to 90');
h_5.CellLabelFormat = '%0.3f'; 
h_5.Colormap = parula;
h_5.GridVisible = 'off';

ax_5 = gca;
ax_5.XDisplayLabels = nan(size(ax_5.XDisplayData));
ax_5.YDisplayLabels = nan(size(ax_5.YDisplayData));

%6
subplot(4,4,4);

h_6 = heatmap(subMatrix_6, 'XLabel', 'Node id from 271 to 359', 'YLabel', 'Node id from 1 to 90');
h_6.CellLabelFormat = '%0.3f'; 
h_6.Colormap = parula;
h_6.GridVisible = 'off';

ax_6 = gca;
ax_6.XDisplayLabels = nan(size(ax_6.XDisplayData));
ax_6.YDisplayLabels = nan(size(ax_6.YDisplayData));

%7
subplot(4,4,7);

h_7 = heatmap(subMatrix_7, 'XLabel', 'Node id from 181 to 270', 'YLabel', 'Node id from 91 to 180');
h_7.CellLabelFormat = '%0.3f'; 
h_7.Colormap = parula;
h_7.GridVisible = 'off';

ax_7 = gca;
ax_7.XDisplayLabels = nan(size(ax_7.XDisplayData));
ax_7.YDisplayLabels = nan(size(ax_7.YDisplayData));

%8
subplot(4,4,8);

h_8 = heatmap(subMatrix_8, 'XLabel', 'Node id from 271 to 359', 'YLabel', 'Node id from 91 to 180');
h_8.CellLabelFormat = '%0.3f'; 
h_8.Colormap = parula;
h_8.GridVisible = 'off';

ax_8 = gca;
ax_8.XDisplayLabels = nan(size(ax_8.XDisplayData));
ax_8.YDisplayLabels = nan(size(ax_8.YDisplayData));

%9
subplot(4,4,9);

h_9 = heatmap(subMatrix_9, 'XLabel', 'Node id from 1 to 90', 'YLabel', 'Node id from 181 to 270');
h_9.CellLabelFormat = '%0.3f'; 
h_9.Colormap = parula;
h_9.GridVisible = 'off';

ax_9 = gca;
ax_9.XDisplayLabels = nan(size(ax_9.XDisplayData));
ax_9.YDisplayLabels = nan(size(ax_9.YDisplayData));

%10
subplot(4,4,10);

h_10 = heatmap(subMatrix_10, 'XLabel', 'Node id from 91 to 180', 'YLabel', 'Node id from 181 to 270');
h_10.CellLabelFormat = '%0.3f'; 
h_10.Colormap = parula;
h_10.GridVisible = 'off';

ax_10 = gca;
ax_10.XDisplayLabels = nan(size(ax_10.XDisplayData));
ax_10.YDisplayLabels = nan(size(ax_10.YDisplayData));

%11
subplot(4,4,13);

h_11 = heatmap(subMatrix_11, 'XLabel', 'Node id from 1 to 90', 'YLabel', 'Node id from 271 to 359');
h_11.CellLabelFormat = '%0.3f'; 
h_11.Colormap = parula;
h_11.GridVisible = 'off';

ax_11 = gca;
ax_11.XDisplayLabels = nan(size(ax_11.XDisplayData));
ax_11.YDisplayLabels = nan(size(ax_11.YDisplayData));

%12
subplot(4,4,14);

h_12 = heatmap(subMatrix_12, 'XLabel', 'Node id from 91 to 180', 'YLabel', 'Node id from 271 to 359');
h_12.CellLabelFormat = '%0.3f'; 
h_12.Colormap = parula;
h_12.GridVisible = 'off';

ax_12 = gca;
ax_12.XDisplayLabels = nan(size(ax_12.XDisplayData));
ax_12.YDisplayLabels = nan(size(ax_12.YDisplayData));

%13
subplot(4,4,11);

h_13 = heatmap(subMatrix_13, 'XLabel', 'Node id from 181 to 270', 'YLabel', 'Node id from 181 to 270');
h_13.CellLabelFormat = '%0.3f'; 
h_13.Colormap = parula;
h_13.GridVisible = 'off';

ax_13 = gca;
ax_13.XDisplayLabels = nan(size(ax_13.XDisplayData));
ax_13.YDisplayLabels = nan(size(ax_13.YDisplayData));

%14
subplot(4,4,12);

h_14 = heatmap(subMatrix_14, 'XLabel', 'Node id from 271 to 359', 'YLabel', 'Node id from 181 to 270');
h_14.CellLabelFormat = '%0.3f'; 
h_14.Colormap = parula;
h_14.GridVisible = 'off';

ax_14 = gca;
ax_14.XDisplayLabels = nan(size(ax_14.XDisplayData));
ax_14.YDisplayLabels = nan(size(ax_14.YDisplayData));

%15
subplot(4,4,15);

h_15 = heatmap(subMatrix_15, 'XLabel', 'Node id from 181 to 270', 'YLabel', 'Node id from 271 to 359');
h_15.CellLabelFormat = '%0.3f'; 
h_15.Colormap = parula;
h_15.GridVisible = 'off';

ax_15 = gca;
ax_15.XDisplayLabels = nan(size(ax_15.XDisplayData));
ax_15.YDisplayLabels = nan(size(ax_15.YDisplayData));

%16
subplot(4,4,16);

h_4 = heatmap(subMatrix_4, 'XLabel', 'Node id from 271 to 359', 'YLabel', 'Node id from 271 to 359');
h_4.CellLabelFormat = '%0.3f'; 
h_4.Colormap = parula;
h_4.GridVisible = 'off';

ax_4 = gca;
ax_4.XDisplayLabels = nan(size(ax_4.XDisplayData));
ax_4.YDisplayLabels = nan(size(ax_4.YDisplayData));