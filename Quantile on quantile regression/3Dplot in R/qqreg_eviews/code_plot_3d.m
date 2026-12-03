%% Importación de datos
%% Section 1
% Entorno de trabajo 
close all; clear all; clc;

% Directorio de trabajo
%pwd % Directorio actual
cd("C:\Users\CESAR\Documents\GitHub\Econometrics\Quantile on quantile regression\3Dplot in R\Matlab_plot_3d")

% Caso archivo Excel XLSXREAD('')
taus = readtable('dataset.xlsx','Sheet', 'taus');
taus_table= readmatrix('dataset.xlsx','Sheet', 'taus');

coefmatrix = readtable('dataset.xlsx','Sheet', 'coefmatrix');
coefmatrix_table= readmatrix('dataset.xlsx','Sheet', 'coefmatrix');

% Convertir de tabla a matriz
% Convertir tabla a matriz numérica
coefmatrix_numeric = table2array(coefmatrix);
taus_numeric = table2array(taus);



fig1=figure;
surf(taus_numeric,taus_numeric,coefmatrix_numeric(1:19,:))
% Etiquetamos los ejes x, y, y z
xlabel('Percentil', 'Interpreter','latex')
ylabel('Percentil', 'Interpreter','latex')
zlabel('Coef. constante ($\alpha$)', 'Interpreter','latex')
%surfc(taus_numeric,taus_numeric,coefmatrix_numeric(1:19,:))
%mesh(taus_numeric,taus_numeric,coefmatrix_numeric(1:19,:))
set(gca,'TickLabelInterpreter','latex')
print(fig1, 'Coef1','-djpeg')
print('grafico1.eps','-depsc')
%surf(taus_numeric,taus_numeric,coefmatrix_numeric(1:19,:), 'EdgeColor', 'none');

fig2=figure;
surf(taus_numeric,taus_numeric,coefmatrix_numeric(20:38,:))
xlabel('Percentil', 'Interpreter','latex')
ylabel('Percentil', 'Interpreter','latex')
zlabel('Coef. ingreso del hogar ($\beta$)', 'Interpreter','latex')
set(gca,'TickLabelInterpreter','latex')
print(fig2, 'Coef2','-djpeg')
print('grafico2.eps','-depsc')

fig3=figure;
surf(taus_numeric,taus_numeric,coefmatrix_numeric(39:57,:))
xlabel('Percentil', 'Interpreter','latex')
ylabel('Percentil', 'Interpreter','latex')
zlabel('Coef. precios 2021 ($\gamma$)', 'Interpreter','latex')
set(gca,'TickLabelInterpreter','latex')
print(fig3, 'Coef3','-djpeg')
print('grafico3.eps','-depsc')
