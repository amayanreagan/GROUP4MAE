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