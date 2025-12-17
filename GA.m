%% GA untuk memaksimalkan f(x,y) pada -2<=x<=2, -2<=y<=2
% f(x,y)=2+exp(-(x^2+y^2))*(sin(4x)+cos(8y))

clc; clear; close all;
rng(1); % supaya hasil GA lebih repeatable

% Fungsi asli (yang ingin dimaksimalkan)
f = @(v) 2 + exp(-(v(1)^2 + v(2)^2)) * (sin(4*v(1)) + cos(8*v(2)));

% GA minimisasi -> ubah jadi minimisasi J = -f
objfun = @(v) -f(v);

% Variabel desain: v = [x y]
nvars = 2;

% Kendala box
lb = [-2 -2];
ub = [ 2  2];

% Opsi GA
opts = optimoptions('ga', ...
    'PopulationSize', 120, ...
    'MaxGenerations', 300, ...
    'EliteCount', 6, ...
    'CrossoverFraction', 0.8, ...
    'MutationFcn', @mutationadaptfeasible, ...
    'FunctionTolerance', 1e-10, ...
    'Display', 'iter', ...
    'PlotFcn', {@gaplotbestf, @gaplotbestindiv});

% Jalankan GA
[xbest, Jbest, exitflag, output] = ga(objfun, nvars, [], [], [], [], lb, ub, [], opts);

% Konversi kembali ke nilai maksimum f
fmax = -Jbest;

fprintf('\n===== HASIL OPTIMISASI (GA) =====\n');
fprintf('x* = %.10f\n', xbest(1));
fprintf('y* = %.10f\n', xbest(2));
fprintf('f(x*,y*) = %.12f \n', fmax);
fprintf('exitflag = %d\n', exitflag);
disp(output);

%% Visualisasi permukaan f(x,y)
x = linspace(lb(1), ub(1), 250);
y = linspace(lb(2), ub(2), 250);
[X,Y] = meshgrid(x,y);
F = 2 + exp(-(X.^2 + Y.^2)) .* (sin(4*X) + cos(8*Y));

figure;
surf(X,Y,F,'EdgeColor','none'); hold on;
xlabel('x'); ylabel('y'); zlabel('f(x,y)');
title('Permukaan f(x,y) dan solusi optimum GA');
colorbar; grid on;
plot3(xbest(1), xbest(2), fmax, 'rp', 'MarkerSize', 12, 'MarkerFaceColor', 'y');
legend('f(x,y)','Solusi GA');
view(45,30);
