clear; clc; close all;

sigma = 0.5;

n_alpha = 300;
n_theta = 300;

alpha_grid = linspace(0.01,0.99,n_alpha);
theta_grid = linspace(0.01,0.99,n_theta);

% =========================================================
% CASES
% =========================================================

case_names = {'gamma_equals_alpha', ...
              'gamma_fixed_05', ...
              'gamma_fixed_02'};

case_titles = {'Symmetric case: \gamma = \alpha', ...
               'Asymmetric case: \gamma = 0.5', ...
               'Asymmetric case: \gamma = 0.2'};

gamma_values = [NaN, 0.5, 0.2];

% =========================================================
% CREATE COMBINED FIGURE
% =========================================================

figure('Position',[100 100 1800 500]);

% =========================================================
% LOOP OVER CASES
% =========================================================

for icase = 1:3

    Region = NaN(n_theta,n_alpha);

    for ia = 1:n_alpha

        alpha = alpha_grid(ia);

        for itheta = 1:n_theta

            theta = theta_grid(itheta);

            lambda = theta^(1/sigma)/(1 + theta^(1/sigma));

            if icase == 1
                gamma = alpha;
            else
                gamma = gamma_values(icase);
            end

            % =================================================
            % INADMISSIBLE REGION
            % =================================================

            if gamma > alpha
                Region(itheta,ia) = 0;
                continue
            end

            a_power = alpha^(1-sigma);

            high_threshold = (lambda/(1-lambda)) ...
                             * (1 - gamma^(1-sigma));

            % =================================================
            % REGION CLASSIFICATION
            %
            % 0 = inadmissible
            % 1 = slack
            % 2 = intermediate
            % 3 = binding
            % =================================================

            if a_power <= lambda

                Region(itheta,ia) = 1;

            elseif a_power > high_threshold

                Region(itheta,ia) = 3;

            else

                Region(itheta,ia) = 2;

            end
        end
    end

    % =====================================================
    % SUBPLOT
    % =====================================================

    subplot(1,3,icase);

    imagesc(alpha_grid,theta_grid,Region);

    set(gca,'YDir','normal');

    % =====================================================
    % COLORMAP
    % =====================================================

    if icase == 1

        % Symmetric case:
        % white = inadmissible (not used)
        % light gray = slack
        % dark gray = binding

        colormap(gca,[1.00 1.00 1.00; ...
                      0.80 0.80 0.80; ...
                      0.20 0.20 0.20]);

        caxis([0 3]);

        cb = colorbar;

        cb.Ticks = [1 3];
        cb.TickLabels = {'Slack','Binding'};

    else

        % Asymmetric case:
        % white = inadmissible
        % light gray = slack
        % medium gray = intermediate
        % dark gray = binding

        colormap(gca,[1.00 1.00 1.00; ...
                      0.80 0.80 0.80; ...
                      0.55 0.55 0.55; ...
                      0.20 0.20 0.20]);

        caxis([0 3]);

        cb = colorbar;

        cb.Ticks = [0.375 1.125 1.875 2.625];
        cb.TickLabels = {'\gamma>\alpha', ...
                         'Slack', ...
                         'Intermediate', ...
                         'Binding'};
    end

    xlabel('\alpha');
    ylabel('\theta');

    title(case_titles{icase});

end

% =========================================================
% EXPORT FIGURE
% =========================================================

exportgraphics(gcf,'regions_alpha_theta_combined.png','Resolution',300);