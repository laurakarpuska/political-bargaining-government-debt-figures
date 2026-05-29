clear; clc; close all;

% =========================================================
% PARAMETERS
% =========================================================

sigma = 0.5;
beta  = 1;
R     = 1;
y     = 1;

theta_list = [0.2, 0.8];
gamma_list = [0.2, 0.5];

n_alpha = 300;
n_bgrid = 2000;

% Common y-axis for all plots
global_ymax = 0.8;

% =========================================================
% FIGURE
% =========================================================

figure('Position',[100 100 1200 850]);

for it = 1:length(theta_list)

    theta = theta_list(it);

    for ig = 1:length(gamma_list)

        gamma = gamma_list(ig);

        alpha_grid = linspace(gamma+0.001,0.99,n_alpha);

        Bstar = NaN(size(alpha_grid));

        for ia = 1:length(alpha_grid)

            alpha = alpha_grid(ia);

            lambda = theta^(1/sigma)/(1 + theta^(1/sigma));

            threshold = (lambda/(1-lambda)) ...
                        * (1 - gamma^(1-sigma));

            % =================================================
            % KEEP ONLY BINDING REGION
            % =================================================

            if alpha^(1-sigma) <= threshold
                continue
            end

            % =================================================
            % GRID SEARCH OVER DEBT
            % =================================================

            b_grid = linspace(0,y/R - 1e-8,n_bgrid);

            V_grid = NaN(size(b_grid));

            for ib = 1:length(b_grid)

                V_grid(ib) = binding_value( ...
                    b_grid(ib), ...
                    alpha, ...
                    gamma, ...
                    y,R,beta,sigma,theta);

            end

            % =================================================
            % LARGEST APPROXIMATE MAXIMIZER
            % =================================================

            Vmax = max(V_grid);

            tol = 1e-8;

            idx = find(V_grid >= Vmax - tol);

            Bstar(ia) = max(b_grid(idx));

        end

        % =====================================================
        % PLOT
        % =====================================================

        subplot(2,2,(it-1)*2 + ig);

        plot(alpha_grid,Bstar, ...
             'LineWidth',2);

        xlabel('\alpha');
        ylabel('Binding-branch debt');

        title(['\theta = ', num2str(theta), ...
               ', \gamma = ', num2str(gamma)]);

        ylim([0 global_ymax]);

        grid on;
        box on;

    end
end

sgtitle('Binding-branch debt as private protection varies');

exportgraphics(gcf, ...
    'binding_branch_debt_alpha_lines.png', ...
    'Resolution',300);

% =========================================================
% VALUE FUNCTION
% =========================================================

function V = binding_value(b,alpha,gamma,...
                           y,R,beta,sigma,theta)

    Y1 = y + b;
    Y2 = y - R*b;

    if Y2 <= 0
        V = -Inf;
        return
    end

    h = Y2/Y1;

    AC = 1 + beta*h^(1-sigma)*alpha^(1-sigma);

    AG = 1 + beta*h^(1-sigma)*gamma^(1-sigma);

    ratio = (theta*AG/AC)^(1/sigma);

    cA = Y1/(1 + ratio);

    g  = ratio*Y1/(1 + ratio);

    V = AC*cA^(1-sigma)/(1-sigma) ...
      + theta*AG*g^(1-sigma)/(1-sigma);

end