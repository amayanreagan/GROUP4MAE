clc;
clear;

studentData = readtable('C:\Users\HP\Documents\MATLAB\STUDENTS DATA.xlsx');

NAME = studentData.NAME;
TRIBE = studentData.TRIBE;
ASSOCIATION =studentData.ASSOCIATION;
HOSTEL_HALL =studentData.HOSTEL_HALL;
STUDENTSNUMBER =studentData.STUDENTSNUMBER;

disp('--- Data Loaded successfully ---');

outputExcel = 'C:\Users\HP\Documents\MATLAB\STUDENTS DATA.xlsx';
writetable(studentData,outputExcel);
fprintf('Data successfully exported: %s\n\n', outputExcel);

fig1 = figure('NAME','HOSTEL_HALL Distribution', 'Visible','on');
histogram(categorical(HOSTEL_HALL),'FaceColor',[0.2 0.6 0.8]);
title('student Distribution by HOSTEL_HALL');
xlabel('Hostel');
ylabel('Number of students');
grid on;

saveas(fig1, ' HOSTEL_HALL_Distribution.png');
fprintf('saved: HOSTEL_HALL_Distribution.png\n');

fig2 = figure('NAME','TRIBE Distribution','Visible','on');
histogram(categorical(TRIBE),'FaceColor',[0.8 0.4 0.2]);
title('Student Distribution by TRIBE');
xlabel('Number of students');
grid on;

saveas(fig2,'TRIBE_Distribution.png');
fprintf('saved:TRIBE_Distribution.png\n');

fig3 = figure('NAME','ASSOCIATION Distribution','Visible','on');
histogram(categorical(ASSOCIATION),'FaceColor',[0.4 0.7 0.3]);
title('Student Distribution by ASSOCIATION');
xlabel(ASSOCIATION);
ylabel('Number of students');
grid on;

saveas(fig3,'ASSOCIATION_Distribution.png');
fprint('Saved:ASSOCIATION_Distribution\n');

disp('Export and plot generation complete!');
