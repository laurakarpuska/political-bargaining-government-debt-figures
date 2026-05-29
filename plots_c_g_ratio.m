clear; clc; close all;

% =========================================================
% PARAMETERS
% =========================================================

sigma = 0.5;
beta  = 1;
R     = 1;
y     = 1;

gamma_list  = [0.2, 0.5];

theta_list  = [0.1, 0.8];
theta_names = {'Low \theta = 0.1', ...
               'High \theta = 0.8'};

n_alpha = 300;

% Fixed debt level for illustration
b = 0.2;

h = (y - R*b)/(y + b);

% =========================================================
% FIGURE
% =========================================================

figure('Position',[100 100 1400 550]);

for igam = 1:length(gamma_list)

    gamma = gamma_list(igam);

    alpha_grid = linspace(gamma+0.001,0.99,n_alpha);

    subplot(1,2,igam);
    hold on;

    for it = 1:length(theta_list)

        theta = theta_list(it);

        RatioGC = NaN(size(alpha_grid));

        for ia = 1:length(alpha_grid)

            alpha = alpha_grid(ia);

            AC = 1 + beta*h^(1-sigma)*alpha^(1-sigma);
            AG = 1 + beta*h^(1-sigma)*gamma^(1-sigma);

            RatioGC(ia) = (theta*AG/AC)^(1/sigma);

        end

        plot(alpha_grid, RatioGC, ...
             'LineWidth',2, ...
             'DisplayName',theta_names{it});

    end

    % Symmetric benchmark
    xline(gamma,'--k','\alpha=\gamma', ...
          'LineWidth',1.5, ...
          'HandleVisibility','off');

    xlabel('\alpha');
    ylabel('g_1/c_{A,1}');

    title(['\gamma = ', num2str(gamma)]);

    legend('Location','best');

    grid on;
    box on;

end

sgtitle('Composition distortion under asymmetric protection');

exportgraphics(gcf, ...
    'composition_ratio_alpha_combined.png', ...
    'Resolution',300);