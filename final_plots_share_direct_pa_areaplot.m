clear; clc; close all;

%% Parameters
y     = 1;
R     = 1;
beta  = 1;
sigma = 0.6;

gamma_list = [0.1, 0.3];

%% Grid
n = 800;
alpha_vec = linspace(0.1, 0.999, n);   % starts at 0.1
theta_vec = linspace(0.001, 1.2, n);

[ALPHA, THETA] = meshgrid(alpha_vec, theta_vec);

%% Figure
figure; hold on;
set(gcf,'Color','w');   % white background

colors = [0.6 0.6 0.6;   % light gray (γ=0.1)
          0   0   0];    % black (γ=0.3)

legend_handles = gobjects(length(gamma_list),1);

for i = 1:length(gamma_list)

    gamma = gamma_list(i);
    GAMMA = gamma .* ones(size(ALPHA));

    admissible = ALPHA > gamma;

    %% Direct-feasibility objects
    N = ( ...
        THETA .* (1 + beta .* GAMMA.^(1-sigma)) .* (ALPHA + R) ...
        ./ ((1 + beta .* ALPHA.^(1-sigma)) .* (R + GAMMA)) ...
        ).^(1/sigma);

    bDF = y .* (1 - ALPHA + (1 - GAMMA).*N) ...
        ./ (ALPHA + R + (GAMMA + R).*N);

    %% Power alternation
    lambda = THETA.^(1/sigma) ./ (1 + THETA.^(1/sigma));
    P = lambda.^(-1/sigma);
    bPA = y .* (P - 1) ./ (1 + R .* P);

    %% Binding condition (direct feasibility)
    lhs = ALPHA.^(1-sigma) ...
        + THETA .* GAMMA.^(1-sigma) .* N.^(1-sigma);

    rhs = THETA .* lambda.^(1-sigma) ...
        .* (ALPHA + GAMMA .* N).^(1-sigma);

    binding = lhs > rhs;
    amplification = bDF > bPA;

    region = admissible & binding & amplification;

    %% Plot region
    C = zeros(size(region,1), size(region,2), 3);
    C(:,:,1) = colors(i,1);
    C(:,:,2) = colors(i,2);
    C(:,:,3) = colors(i,3);

    h = imagesc(alpha_vec, theta_vec, C);
    set(h, 'AlphaData', 0.45 * double(region));

    legend_handles(i) = patch(nan, nan, colors(i,:), ...
        'FaceAlpha',0.45, 'EdgeColor','none');

end

set(gca,'YDir','normal');

xlabel('\alpha');
ylabel('\theta');
title('Direct feasibility amplification regions');

xlim([0.1 1]);
ylim([0 1.2]);

grid off;
box on;

legend(legend_handles, ...
    {'\gamma = 0.1','\gamma = 0.3'}, ...
    'Location','northeast');